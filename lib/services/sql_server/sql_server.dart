import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:mysql_client/mysql_client.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';
import 'package:quroosh_menu/model/database/database_model/server_message_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:mssql_connection/mssql_connection.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:ready_extensions_dart/ready_extensions_dart.dart';



class SqlServerController with ChangeNotifier {
  late Socket clint;
  int port=0;
  String ipAddress='',userName='',userId='',waiterId='',queryData='';
  bool isConnected=false;
  bool connecting=false;
  final SqlServerDatabaseHelper sqlServerDatabaseHelper= SqlServerDatabaseHelper();
  MssqlConnection sqlConnection = MssqlConnection.getInstance();
  late MySQLConnection mySQLConnection;
  Future<bool> getConnect(AppDataController appDataController)async{
    if(!Platform.isAndroid){
      sqlConnection = MssqlConnection.getInstance();
      print("${sqlConnection.isConnected} sqlConnection.isConnected");
      await connectToServer(appDataController);
      sqlConnection = MssqlConnection.getInstance();
      print("${sqlConnection.isConnected} sqlConnection.isConnected");
    }else{
      print("${mySQLConnection.connected} mySQLConnection.connected");
      await connectToServerIos(appDataController);
      print("${mySQLConnection.connected} mySQLConnection.connected");
    }
    return isConnected;
  }
  Future<void> connectToServer(AppDataController appDataController) async {
    try{
      print("${appDataController.connectCashier.toMap()} value");
      await sqlConnection.connect(
          ip:appDataController.connectCashier.ipAddress.toString(),
          port: appDataController.connectCashier.port.toString(),
          databaseName: appDataController.connectCashier.databaseName.toString(),
          username: appDataController.connectCashier.userName.toString(),
          password: appDataController.connectCashier.password.toString())
          .then((value) {
        print("$value isConnected");
        if (value) {
          //        toastMessage("Connection Established", color: Colors.green);
          isConnected=value;
          print("$isConnected isConnected ");
        } else {
          print("$isConnected isConnected value");
//          toastMessage("Connection Failed", color: Colors.redAccent);
          isConnected=false;
        }
      });
    }catch(e){
      print("$e no Connected");
      connecting=false;
      isConnected=false;
    }
    notifyListeners();
  }
  Future<void> connectToServerIos(AppDataController appDataController) async {
    try{
      mySQLConnection = await MySQLConnection.createConnection(
          host:appDataController.connectCashier.ipAddress.toString(),
          port: appDataController.connectCashier.port.toInt(),
          databaseName: appDataController.connectCashier.databaseName.toString(),
          userName: appDataController.connectCashier.userName.toString(),
          password: appDataController.connectCashier.password.toString()
      );
      final pool = MySQLConnectionPool(
        host:appDataController.connectCashier.ipAddress.toString(),
        port: appDataController.connectCashier.port.toInt(),
        databaseName: appDataController.connectCashier.databaseName.toString(),
        userName: appDataController.connectCashier.userName.toString(),
        password: appDataController.connectCashier.password.toString(),
        maxConnections: 10,
      );
      print("${pool.port} pool.port");
      print("${mySQLConnection.connected} isConnected");
      await mySQLConnection.connect(timeoutMs: 10).then((value) {
        print("${mySQLConnection.connected} isConnected");
        if (mySQLConnection.connected) {
          //        toastMessage("Connection Established", color: Colors.green);
          isConnected=mySQLConnection.connected;
          print("$isConnected isConnected ");
        } else {
          print("$isConnected isConnected value");
//          toastMessage("Connection Failed", color: Colors.redAccent);
          isConnected=false;
        }
      });
    }catch(e){
      print("$e no Connected");
      connecting=false;
      isConnected=false;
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
      sqlConnection.disconnect();
      isConnected=false;
    } catch (e) {
      print("$e result");
    }
    notifyListeners();
  }
  doInsert(query)async{
    try{
      queryData= await sqlConnection.writeData(query);
    }catch(e){
      queryData=e.toString();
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
