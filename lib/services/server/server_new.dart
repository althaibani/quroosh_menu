import 'dart:convert';
import 'dart:io';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/sale_items.dart';
import 'package:quroosh_menu/model/database/database_model/server_message_data.dart';
import 'package:flutter/cupertino.dart';
import '../../model/database/database_model/orders.dart';
import '../../model/database/database_model/sales.dart';




class ServerSocket with ChangeNotifier {
  late HttpClient clint=HttpClient();
  ServerMember serverMember=ServerMember();
  int port=0;
  String ipAddress='',userName='',userId='',waiterId='',cashierName='';
  bool isConnected=false;
  bool connecting=false;
  final DatabaseHelper _databaseHelper= DatabaseHelper();


  Future<void> startConnectToServer(AppDataController appDataController)async{
    try{
      connecting=true;
      clint=HttpClient();
      clint.connectionTimeout=const Duration(seconds: 5);
      if(appDataController.connectCashier.ipAddress!=null){
        await setWaiterData(appDataController);
        HttpClientRequest request = await clint.post(ipAddress, port, 'server_member');
        request.headers.set('Content-Type', 'application/json; charset=utf-8');
        request.write(jsonEncode({"server_member": serverMember.toMap()}));
        HttpClientResponse response =await request.close();
        if (response.statusCode == HttpStatus.ok) {
          final responseData = await response.transform(Utf8Decoder().cast()).join();
          Map<String, dynamic>? dataMap =await dataJsonDecode(responseData);
          ServerData serverData = ServerData.fromMap(dataMap);
          if(serverData.cashierName!=null){
            cashierName=serverData.cashierName??'';
            connecting=false;
            isConnected=true;
          }
        } else {
          print('Error: ${response.statusCode}');
          isConnected=false;
          connecting=false;
        }
      }
      else{
        isConnected=false;
        connecting=false;
      }
    }catch(e){
      isConnected = false;
      connecting=false;
      print("$e startConnectToServer");
    }
    notifyListeners();
  }
  Future<int> sendOrderToServer(AppDataController appDataController,Orders order)async {
    int responseType=1;
    try{
      await reConnectToServer(appDataController);
      clint=HttpClient();
      if(appDataController.connectCashier.ipAddress!=null){
        if (serverMember.address != null) {
          await setWaiterData(appDataController);
        }
        clint.connectionTimeout=const Duration(seconds: 20);
        HttpClientRequest request = await clint.post(ipAddress, port, 'order',);
        request.headers.set('Content-Type', 'application/json; charset=utf-8');
        request.write(jsonEncode({"order": order.toServer()}));
        HttpClientResponse response = await request.close();
        if (response.statusCode == HttpStatus.ok) {
          final responseData = await response.transform(Utf8Decoder()).join();
          Map<String, dynamic>? dataMap = await dataJsonDecode(responseData);
          ServerData serverData = ServerData.fromMap(dataMap);
          if (serverData.orderStatus != null) {
            bool found=await OrderController().checkOrderFound(serverData.orderStatus!.orderId);
            if(found){
              await OrderController().setOrderStatusFromServer(orderStatus: serverData.orderStatus!);
            }
            responseType=1;
          }
        } else {
          print('Error: ${response.statusCode}');
          isConnected = false;
          responseType=2;
        }
      }else{
        responseType=3;
      }
    }catch(e){
      isConnected = false;
      responseType=2;
      print("$e sendOrderToServer");
    }
    notifyListeners();
    return responseType;
  }

  Future<int> checkOrdersFromServer(AppDataController appDataController, OrderController orderController)async {
    int responseType=1;
    try{
      await reConnectToServer(appDataController);
      clint=HttpClient();
      clint.connectionTimeout=const Duration(seconds: 20);
      if(appDataController.connectCashier.ipAddress!=null){
        if (serverMember.address != null) {
          await setWaiterData(appDataController);
        }
        List<OrderStatus> orderStatusList=await orderController.getOrderForUpdateStatus();
        if(orderStatusList.isNotEmpty){
          HttpClientRequest request = await clint.post(ipAddress, port, 'orders_status');
          request.headers.set('Content-Type', 'application/json; charset=utf-8');
          var orderStatusMap = orderStatusList.map((dynamic) => dynamic.toServerMap()).toList();
          request.write(jsonEncode({"all_orders_status": orderStatusMap}));
          HttpClientResponse response = await request.close();
          if (response.statusCode == HttpStatus.ok) {
            final responseData = await response.transform(Utf8Decoder()).join();
            Map<String, dynamic>? dataMap = await dataJsonDecode(responseData);
            ServerData serverData = ServerData.fromMap(dataMap);
            if (serverData.orderStatusList != null) {
              orderController.updateOrderStatus(orderStatusList: serverData.orderStatusList);
              responseType=1;
            }
          } else {
            print('Error: ${response.statusCode}');
            isConnected = false;
            responseType=2;
          }
        }}else{
        responseType=3;
      }

    }catch(e){
      isConnected = false;
      responseType=2;
      print("$e checkOrdersFromServer");
    }
    notifyListeners();
    return responseType;
  }
  Future<int> sendUnSendOrdersToServer(AppDataController appDataController)async {
    int responseType=1;
    try{
      await reConnectToServer(appDataController);
      clint=HttpClient();
      clint.connectionTimeout=const Duration(seconds: 20);
      if(appDataController.connectCashier.ipAddress!=null){
        if (serverMember.address != null) {
          await setWaiterData(appDataController);
        }
        List<Orders> ordersItem =await OrderController().resendUnSendOrders();
        if(ordersItem.isNotEmpty){
          HttpClientRequest request = await clint.post(ipAddress, port, 'send_orders_list');
          request.headers.set('Content-Type', 'application/json; charset=utf-8');
          var ordersItemMap = ordersItem.map((dynamic) => dynamic.toServer()).toList();
          request.write(jsonEncode({"send_orders_list": ordersItemMap}));
          HttpClientResponse response = await request.close();
          if (response.statusCode == HttpStatus.ok) {
            final responseData = await response.transform(Utf8Decoder()).join();
            Map<String, dynamic>? dataMap = await dataJsonDecode(responseData);
            ServerData serverData = ServerData.fromMap(dataMap);
            if (serverData.orderStatusList != null) {
              for(var item in serverData.orderStatusList!){
                bool found=await OrderController().checkOrderFound(item.orderId);
                if(found){
                  await OrderController().setOrderStatusFromServer(orderStatus: item);
                }
              }
              responseType=1;
            }
          } else {
            print('Error: ${response.statusCode}');
            isConnected = false;
            responseType=2;
          }
        }}else{
        responseType=3;
      }

    }catch(e){
      isConnected = false;
      responseType=2;
      print("$e checkOrdersFromServer");
    }
    notifyListeners();
    return responseType;
  }
  Future<void> getTablesFromServer(AppDataController appDataController,queryParameters)async {
    try {
      await reConnectToServer(appDataController);
      clint=HttpClient();
      clint.connectionTimeout=const Duration(seconds: 20);
      if (appDataController.connectCashier.ipAddress != null) {
        if(serverMember.address != null) {
          await setWaiterData(appDataController);
        }
        HttpClientRequest request = await clint.get(ipAddress, port, 'tables');
        request.headers.set('Content-Type', 'application/json; charset=utf-8');
        HttpClientResponse response = await request.close();
        if (response.statusCode == HttpStatus.ok) {
          final responseData = await response.transform(Utf8Decoder()).join();
          Map<String, dynamic>? dataMap = await dataJsonDecode(responseData);
          ServerData serverData = ServerData.fromMap(dataMap);
          if (serverData.tablesStatus != null) {
            await _databaseHelper.insertTableDB(
                "sma_resturant_tables", serverData.tablesStatus);
            isConnected=true;
          }
        } else {
          print('Error: ${response.statusCode}');
          isConnected = false;
        }
      }
    } catch (e) {
      isConnected = false;
      print("$e getTablesFromServer");
    }
    notifyListeners();
  }

  Future<List<Sales>> getOrdersFromServer(AppDataController appDataController,
      {required userId,required waiterId,
        String? starDate,String? endDate,String? saleStatus,String? customer,})async {
    List<Sales> salesList = [];
    try {
      await reConnectToServer(appDataController);
      clint=HttpClient();
      clint.connectionTimeout=const Duration(seconds: 20);
      if (appDataController.connectCashier.ipAddress != null) {
        if (serverMember.address != null) {
          await setWaiterData(appDataController);
        }
        HttpClientRequest request = await clint.get(ipAddress, port, 'get_orders');
        request.headers.set('Content-Type', 'application/json; charset=utf-8');
        if(starDate!=null){
          request.headers.add('star_date',starDate.toString());
        }if(endDate!=null){
          request.headers.add('end_date',endDate.toString());
        }if(saleStatus!=null){
          request.headers.add('sale_status',saleStatus.toString());
        }if(customer!=null){
          request.headers.add('customer',customer.toString());
        }
        request.headers.add('waiter_id',waiterId.toString());
        request.headers.add('user_id',userId.toString());
        HttpClientResponse response = await request.close();
        if (response.statusCode == HttpStatus.ok) {
          final responseData = await response.transform(Utf8Decoder()).join();
          Map<String, dynamic>? dataMap = await dataJsonDecode(responseData);
          ServerData serverData = ServerData.fromMap(dataMap);
          if (serverData.salesList != null) {
            salesList = serverData.salesList!;
            isConnected=true;
          }
        } else {
          print('Error: ${response.statusCode}');
          isConnected = false;
          salesList = [];
        }
      }
    } catch (e) {
      salesList = [];
      isConnected = false;
      isConnected = false;
      print("$e getOrdersFromServer");
    }
    notifyListeners();
    return salesList;
  }
  Future<List<SaleItems>> getOrderItemsFromServer(AppDataController appDataController,queryParameters)async {
    List<SaleItems> saleItemsList = [];
    try {
      await reConnectToServer(appDataController);
      clint=HttpClient();
      clint.connectionTimeout=const Duration(seconds: 20);
      if (appDataController.connectCashier.ipAddress != null) {
        if (serverMember.address != null) {
          await setWaiterData(appDataController);
        }
        HttpClientRequest request = await clint.get(ipAddress, port, 'get_order_items');
        request.headers.set('Content-Type', 'application/json; charset=utf-8');
        request.headers.add('sale_id',"$queryParameters");
        HttpClientResponse response = await request.close();
        if (response.statusCode == HttpStatus.ok) {
          final responseData = await response.transform(Utf8Decoder().cast()).join();
          Map<String, dynamic>? dataMap = await dataJsonDecode(responseData);
          ServerData serverData = ServerData.fromMap(dataMap);
          if (serverData.saleItemsList != null) {
            saleItemsList=serverData.saleItemsList!;
            print("${saleItemsList.length} saleItemsListsaleItemsList");
          }
        } else {
          saleItemsList=[];
          print('Error: ${response.statusCode}');
          isConnected = false;
        }
        notifyListeners();
      }
    } catch (e) {
      saleItemsList=[];
      isConnected = false;
      print("$e getOrderItemsFromServer");
    }
    return saleItemsList;
  }

  Future<void> setWaiterData(AppDataController appDataController)async{
    userId=appDataController.appData.userId.toString();
    userName=appDataController.appData.userName.toString();
    waiterId=appDataController.appData.waiterId.toString();
    ipAddress=appDataController.connectCashier.ipAddress;
    port=int.parse(appDataController.connectCashier.port.toString());
    serverMember=ServerMember(
          userId: userId,
          waiterId: waiterId,
          userName: userName,
          address: ipAddress,
          port:port
      );
      notifyListeners();
   }

   Future<void> reConnectToServer(AppDataController appDataController)async {
    try{
      if(!isConnected){
        await startConnectToServer(appDataController);
      }
    }catch(e){
      isConnected=false;
    }
    notifyListeners();
  }
  Future<void> closeFlutterServer()async {
    try{
//      clint.close();
      isConnected=false;
    }catch(e){
      print("$e");
      isConnected=false;
    }
    notifyListeners();
  }


  Future<Map<String, dynamic>>dataJsonDecode(data)async{
    print(data);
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
