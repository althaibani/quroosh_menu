import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/server_message_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:network_info_plus/network_info_plus.dart';

import '../../controller/helper/arabic_english_numbers.dart';
import '../../root/root_management.dart';


const int chunkSize = 1024;
class ServerSocket22 with ChangeNotifier {
  late Socket clint;
  int port=0;
  String ipAddress='',userName='',userId='',waiterId='',cashierName='';
  bool isConnected=false;
  bool connecting=false;
  final DatabaseHelper _databaseHelper= DatabaseHelper();

  Future<void> connectToServer(AppDataController appDataController,
      OrderController orderController,{Function()? sendData}) async {
    try{
    connecting=true;
    ipAddress=await getLocalIPAddress();
    print('$ipAddress ipAddress');
    port=9001;
    notifyListeners();
    userId=appDataController.appData.userId.toString();
    userName=appDataController.appData.userName.toString();
    waiterId=appDataController.appData.waiterId.toString();
    if(appDataController.connectCashier.addIp){
      await checkForFlutterServer2(appDataController.connectCashier.ipAddress).then((onValue){
        if (onValue) {
          isConnected=true;
        }
      });
//      await Future.delayed(const Duration(milliseconds: 35));
      }else{
      await checkFlutterServer();
    }
    if(!isConnected){
      await Future.delayed(const Duration(seconds: 4));
    }
    if(!isConnected){
      await Future.delayed(const Duration(seconds: 4));
    }
    if(isConnected){
      await sendConnectServer();
      await Future.delayed(const Duration(milliseconds: 100));
      if(sendData!=null){
        await sendData();
        await Future.delayed(const Duration(milliseconds: 100));
      }
      await resendOrders(appDataController);
      handleConnection(clint);
      clint.listen((data) async{
//        print('Received data: ${utf8.decode(data)}');
        await serverMessage(data,orderController,appDataController);
      }, onDone: () {
        print('Disconnected from server');
        isConnected=false;
        connecting=false;
        notifyListeners();
      },onError: (error)async {
        print('Socket error: $error');
        isConnected=false;
        connecting=false;
        clint.close();
        notifyListeners();
      },);
      }else{
      connecting=false;
    }
    }catch(e){
      print(e);
      connecting=false;
    }
    notifyListeners();
  }
  Future<void> closeFlutterServer()async {
    try{
      await clint.close();
      isConnected=false;
    }catch(e){
      print("$e");
      isConnected=false;
    }
    notifyListeners();
  }

  Future<void> checkFlutterServer()async {
    ipAddress=ipAddress!=''?ipAddress:await getLocalIPAddress();
    List<String> connectedDevices =  scanNetworkForConnectedDevices();
    for (String device in connectedDevices) {
      print("$device device");
      await Future.delayed(const Duration(milliseconds: 35));
      await checkForFlutterServer(device).then((onValue){
        if (onValue) {
          isConnected=true;
        }
      });
      if(isConnected){
        break;
      }
    }
    notifyListeners();
  }

  sendConnectServer()async{
    ServerMember serverMember=ServerMember(
        userId: userId,
        waiterId: waiterId,
        userName: userName,
        address: ipAddress,
        port:port
    );
    var message={
      "server_member": serverMember.toMap(),
    };
    await sendMessage(message);
    connecting=false;
    notifyListeners();
  }
  serverListen(){
  }
  Future<void> sendMessage(message) async {
    try{
      if(isConnected){
        await sendDataToServer(message);
      }
    }catch(e){
      print(e);
    }
  }
  Future<void> sendDataToServer(Map<String, dynamic> data) async {
    String jsonData = json.encode(data);
    List<int> dataBytes = utf8.encode(jsonData);
    int dataLength = dataBytes.length;
    clint.write(dataLength.toString().padLeft(10, '0'));
    int totalChunks = (dataBytes.length / chunkSize).ceil();
    for (int i = 0; i < totalChunks; i++) {
      int start = i * chunkSize;
      int end = start + chunkSize;
      if (end > dataBytes.length) end = dataBytes.length;
      List<int> chunk = dataBytes.sublist(start, end);
      clint.add(chunk);
      await clint.flush();
      List<int> response = await clint.timeout(Duration(seconds: 5)).first;
      if (utf8.decode(response) != 'ACK') {
        print('Failed to receive acknowledgment');
        break;
      }
    }
  }
  Future<void> sendOrder(orderData) async {
    try{
      var order={
        "order":orderData
      };
      await sendMessage(order);
    }catch(e){
      print(e);
    }
  }



  Future<void> send(message,{int type=1})async{
    try{
      print("$message message");
       clint.write(json.encode(message));
       clint.flush();
       await Future.delayed(Duration(milliseconds: 500));
      print("$message messagemessage");
    }catch(e){
      if(type==2){

      }
      print(e);
    }
  }

  List<String> scanNetworkForConnectedDevices(){
    List<String> connectedDevices = [];
    String networkPrefix = getNetworkPrefix(ipAddress);
    for (int i = 1; i <= 254; i++) {
      String deviceIP = '$networkPrefix$i';
      connectedDevices.add(deviceIP);
    }
    return connectedDevices;
  }

  String getNetworkPrefix(String localIP) {
    List<String> ipParts = localIP.split('.');
    return '${ipParts[0]}.${ipParts[1]}.${ipParts[2]}.';
  }

  Future<bool> checkForFlutterServer(String deviceIP) async {
    bool state=false;
    try {
      Socket.connect(deviceIP, 9001,timeout: Duration(seconds: 1)).then((socket) {
        print("${socket.isBroadcast} socket.isBroadcast");
        state=true;
        isConnected=true;
        clint=socket;
        notifyListeners();
      }).catchError((e) {
        state=false;
      });
    } catch (e) {
      state=false;
      print("$e connect");
    }
    return state;
  }
  Future<bool> checkForFlutterServer2(String deviceIP) async {
    bool state=false;
    try {
      await Socket.connect(deviceIP, 9001,timeout: Duration(seconds: 1)).then((socket) {
        print("${socket.isBroadcast} socket.isBroadcast");
        state=true;
        isConnected=true;
        clint=socket;
        notifyListeners();
      }).catchError((e) {
        state=false;
      });
    } catch (e) {
      state=false;
      print("$e connect");
    }
    return state;
  }

  Future<String> getLocalIPAddress() async {
    String? wifiIP;
    try {
      final info = NetworkInfo();
      wifiIP = await info.getWifiIP();

      if (wifiIP != null) {
        print('$wifiIP wifiIP');
        return wifiIP.toEnglishNumbers(); // <— التغيير هنا
      } else {
        print('No network connection');
        wifiIP = '';
      }
    } catch (e) {
      print(e);
      wifiIP = '';
    }

    return wifiIP.toEnglishNumbers(); // <— التغيير هنا
  }
  Future<void> serverMessage(var data,OrderController orderController,AppDataController appDataController)async{
    Map<String, dynamic>? dataMap =await dataJsonDecode2(data);
    log("$dataMap betData");
    ServerData serverData = ServerData.fromMap(dataMap);
    if(serverData.orderStatus!=null){
      bool found=await orderController.checkOrderFound(serverData.orderStatus!.orderId);
      if(found){
      await orderController.setOrderStatusInServer(serverData.orderStatus!);
      BuildContext? context=rootNavigatorKey.currentContext;
      final currentPath = GoRouter.of(context!).routeInformationProvider.value.uri.path;
      if(currentPath=='/MenuScreen/OrderScreen'){
        orderController.getOrderForScreen(appDataController);
      }
      }
    }else if(serverData.orderStatusList!=null){
      for(var item in serverData.orderStatusList!){
        bool found=await orderController.checkOrderFound(item.orderId);
        if(found){
          await orderController.setOrderStatusInServer(item);
        }
      }
    } else if(serverData.tablesStatus!=null){
      await _databaseHelper.insertTableDB("sma_resturant_tables",serverData.tablesStatus);
    }else if(serverData.cashierName!=null){
      cashierName=serverData.cashierName??'';
    }
    notifyListeners();
  }
  resendOrders(AppDataController appDataController)async{
    List<OrderData> orderDataList=await OrderController().resendAllOrder(appDataController);
    print("${orderDataList.length} orderDataList.length");
    if(orderDataList.isNotEmpty){
      var ordersMap = orderDataList.map((dynamic) => dynamic.toMap()).toList();
      var order={
        "orders":ordersMap
      };
      await sendMessage(order);
    }
  }
  resendStatusOrders()async{
    List<OrderStatus> orderDataList=await OrderController().resendAllStatusOrder();
    print("${orderDataList.length} OrderStatusList.length");
    if(orderDataList.isNotEmpty){
      var ordersMap = orderDataList.map((dynamic) => dynamic.toMap()).toList();
      var data={"all_order_status": ordersMap};
      await sendMessage(data);
    }
  }
  void handleConnection(Socket socket) async {
    List<int> buffer = [];
    List<int> lengthBytes = [];
    while (lengthBytes.length < 10) {
      lengthBytes.addAll(await socket.timeout(Duration(seconds: 5)).first);
    }
    int expectedLength = int.parse(utf8.decode(lengthBytes));
    await for (var data in socket) {
      buffer.addAll(data);
      socket.add(utf8.encode('ACK'));
      if (buffer.length >= expectedLength) {
        String jsonData = utf8.decode(buffer);
        buffer.clear();
        Map<String, dynamic> receivedData = json.decode(jsonData);
        print('Received data: $receivedData');
      }
    }
  }
  Future<Map<String, dynamic>>dataJsonDecode2(data)async{
    Map<String, dynamic> dataMap ;
    String jsonString = utf8.decode(data);
    StringBuffer buffer = StringBuffer();
    buffer.write(jsonString);
    try {
      dataMap = await json.decode(buffer.toString());
      print(dataMap);
      buffer.clear();
    } catch (e) {
      try {
        dataMap = await json.decode(buffer.toString());
        print(dataMap);
        buffer.clear();
      } catch (e) {
        dataMap={};
        print('Error decoding JSON: $e');
      }
      dataMap={};
      print('Error decoding JSON: $e');
    }
    return dataMap;
  }

}
