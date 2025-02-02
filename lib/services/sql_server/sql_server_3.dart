import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';
import 'package:quroosh_menu/model/database/database_model/server_message_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:sql_conn/sql_conn.dart';
import 'package:network_info_plus/network_info_plus.dart';

import '../../model/database/sql_server_database_helper.dart';


class SqlServerController3 with ChangeNotifier {
  late Socket clint;
  int port=0;
  String ipAddress='',userName='',userId='',waiterId='';
  bool isConnected=false;
  bool connecting=false;
  final SqlServerDatabaseHelper sqlServerDatabaseHelper= SqlServerDatabaseHelper();

  Future<void> connectToServer(AppDataController appDataController) async {
    try{
      await SqlConn.connect(
          ip:appDataController.connectCashier.ipAddress.toString(),
          port: appDataController.connectCashier.port.toString(),
          databaseName: appDataController.connectCashier.databaseName.toString(),
          username: appDataController.connectCashier.userName.toString(),
          password: appDataController.connectCashier.password.toString());


      if(SqlConn.isConnected){
        isConnected=true;
      }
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
      SqlConn.disconnect();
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
