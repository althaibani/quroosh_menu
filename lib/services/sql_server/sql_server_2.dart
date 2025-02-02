import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';
import 'package:quroosh_menu/model/database/database_model/server_message_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:mysql_client/mysql_client.dart';
import 'package:network_info_plus/network_info_plus.dart';



class SqlServerController with ChangeNotifier {
  late Socket clint;
  int port=0;
  String ipAddress='',userName='',userId='',waiterId='';
  bool isConnected=false;
  bool connecting=false;
  final SqlServerDatabaseHelper sqlServerDatabaseHelper= SqlServerDatabaseHelper();
  late MySQLConnection sqlConnection;

  Future<void> connectToServer(AppDataController appDataController) async {
    try{
       sqlConnection=await MySQLConnection.createConnection(
           host:appDataController.connectCashier.ipAddress.toString(),
          port: appDataController.connectCashier.port,
          databaseName: appDataController.connectCashier.databaseName.toString(),
          userName: appDataController.connectCashier.userName.toString(),
          password: appDataController.connectCashier.password.toString());
       if(sqlConnection.connected){
         isConnected=true;
       }
       print("${sqlConnection.connected} sqlConnection.connected");
    }catch(e){
      print("$e no Connected");
      connecting=false;
    }
    notifyListeners();
  }
  Future<String> getLocalIPAddress() async {
    String? wifiIP;
    try{
      final info = NetworkInfo();
      wifiIP = await info.getWifiIP();
      if (wifiIP!=null) {
        return wifiIP;
      } else {
        wifiIP='';
        print('No network connection');
      }
    }catch(e){
      print(e);
      wifiIP='';
    }
    return wifiIP;
  }
  Future<void> closeSqlServer() async {
    try {
      sqlConnection.close();
      isConnected=false;
    } catch (e) {
      print("$e result");
    }
    notifyListeners();
  }
  Future<void> getTablesFormServer() async {
    try {

      List<Sales> result = await sqlServerDatabaseHelper.retrieveSalesFromDb("SELECT * FROM sma_orders");
      log("${result.length} result");
      log("${result.first.toMap()} result");
    } catch (e) {
      print("$e result");
    }
  }
}
