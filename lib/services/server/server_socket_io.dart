import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/server_message_data.dart';
import 'package:client_server_sockets/client_server_sockets.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:network_info_plus/network_info_plus.dart';

import '../../controller/helper/arabic_english_numbers.dart';
import '../../root/root_management.dart';


class ServerSocket2 with ChangeNotifier {
  late Client clint=Client.instance;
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
      port=9011;
      notifyListeners();
      userId=appDataController.appData.userId.toString();
      userName=appDataController.appData.userName.toString();
      waiterId=appDataController.appData.waiterId.toString();
      if(appDataController.connectCashier.addIp){
        await checkForFlutterServer2(appDataController.connectCashier.ipAddress,
            appDataController,orderController).then((onValue){
          if (onValue) {
            isConnected=true;
          }
        });
//      await Future.delayed(const Duration(milliseconds: 35));
      }else{
        await checkFlutterServer(appDataController,orderController);
      }
      if(!isConnected){
        await Future.delayed(const Duration(seconds: 4));
      }
      if(!isConnected){
        await Future.delayed(const Duration(seconds: 4));
      }
      print("objectobjectobject");
      if(isConnected){
        clint=Client.instance;
        print("objectobjectobject");
        await clint.connect(ipAddress, port:9011,
            onClientError: (error) {
              print("Client error: $error");
            },
            onServerData: (data) async{
              await serverMessage(data,orderController,appDataController);
            },
            onServerError: (error) {
              print('Socket error: $error');
              isConnected=false;
              connecting=false;
              clint.disconnect();
            },
            onServerStopped: () {
              print('Disconnected from server');
              isConnected=false;
              connecting=false;
              notifyListeners();
            }).then((socket) {
          print("${socket} socket.isBroadcast");
          isConnected=socket;
          notifyListeners();
        }).catchError((e) {
          isConnected=false;
        });

        await sendConnectServer();
        await Future.delayed(const Duration(milliseconds: 100));
        if(sendData!=null){
          await sendData();
          await Future.delayed(const Duration(milliseconds: 100));
        }
        await resendOrders(appDataController);
        await Future.delayed(Duration(milliseconds: 1000));
        await resendStatusOrders();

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
      clint.disconnect();
      isConnected=false;
    }catch(e){
      print("$e");
      isConnected=false;
    }
    notifyListeners();
  }

  Future<void> checkFlutterServer(AppDataController appDataController,
      OrderController orderController)async {
    ipAddress=ipAddress!=''?ipAddress:await getLocalIPAddress();
    List<String> connectedDevices =  scanNetworkForConnectedDevices();
    for (String device in connectedDevices) {
      print("$device device");
      await Future.delayed(const Duration(milliseconds: 35));
      await checkForFlutterServer(device,appDataController,orderController).then((onValue){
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
    var data={"server_member": serverMember.toMap()};
    await sendMessage(data);
    connecting=false;
    notifyListeners();
  }
  serverListen(){
  }
  Future<void> sendMessage(message) async {
    try{
      if(isConnected){
        await sendMessage(message);
      }
    }catch(e){
      print(e);
    }
  }

  Future<void> sendOrder(orderData) async {
    try{
      var order={"order": orderData};
      await sendMessage(order);
    }catch(e){
      print(e);
    }
  }



  Future<void> send(message,{int type=1})async{
    try{
      clint.send(message);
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

  Future<bool> checkForFlutterServer(String deviceIP,AppDataController appDataController,
      OrderController orderController) async {
    bool state=false;
    try {
      clint.connect(deviceIP, port:9011).then((socket) {
        if(socket){
          print("${socket} socket.isBroadcastisBroadcast");
          clint.disconnect();
          print("${socket} socket.isBroadcast");
          state=socket;
          isConnected=socket;
          ipAddress=deviceIP;
          notifyListeners();
        }
      }).catchError((e) {
        state=false;
      });
    } catch (e) {
      state=false;
      print("$e connect");
    }
    return state;
  }
  Future<bool> checkForFlutterServer2(String deviceIP,AppDataController appDataController,
      OrderController orderController) async {
    bool state=false;
    try {
      await clint.connect(deviceIP, port:9011).then((socket) {
          if(socket){clint.disconnect();}
        print("${socket} socket.isBroadcast");
        state=socket;
        isConnected=socket;
        ipAddress=deviceIP;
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
    Map<String, dynamic>? dataMap =await dataJsonDecode(data);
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
      var data={"orders": ordersMap};
      await sendMessage(data);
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
  Future<Map<String, dynamic>>dataJsonDecode(data)async{
    Map<String, dynamic> dataMap ;
    try {
      dataMap =await json.decode(data);
      print(dataMap);
    } catch (e) {
      dataMap={};
      print('Error decoding JSON: $e');
    }
    return dataMap;
  }

}
