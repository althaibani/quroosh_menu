import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:mysql_client_plus/mysql_client_plus.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';
import 'package:quroosh_menu/model/database/database_model/server_message_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:mssql_connection/mssql_connection.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:ready_extensions_dart/ready_extensions_dart.dart';



import 'dart:async';
import 'dart:math';

class SqlServerController with ChangeNotifier {
  late Socket clint;
  int port=0;
  String ipAddress='',userName='',userId='',waiterId='',queryData='';
  bool isConnected=false;
  bool connecting=false;
  bool _disposed = false;

  Timer? _healthTimer;
  int _retryAttempt = 0;
  final _rand = Random();

  final SqlServerDatabaseHelper sqlServerDatabaseHelper= SqlServerDatabaseHelper();
  MssqlConnection sqlConnection = MssqlConnection.getInstance();
  late MySQLConnection mySQLConnection;

  Future<bool> getConnect(AppDataController appDataController) async {
    if (await NetworkCheckerImplement().getLocalIPAddress() != '') {
      if (Platform.isAndroid) {
        sqlConnection = MssqlConnection.getInstance();
        print("getConnect");
        await connectToServer(appDataController);
        _startHealthMonitor(appDataController);
      } else {
        await connectToServerIos(appDataController);
        _startHealthMonitor(appDataController);
      }
    }else{
      ToastWidget.getToast(LocaleKeys.wifi_wrong.tr());
    }
    return isConnected;
  }

  /// يعيد الاتصال عند الحاجة مع backoff
  Future<void> ensureConnected(AppDataController appDataController) async {
    if (isConnected || connecting) return;
    await _reconnect(appDataController);
  }

  Future<void> connectToServer(AppDataController appDataController) async {
    try{
      if (await NetworkCheckerImplement().getLocalIPAddress() != '') {
      connecting = true;
      final ok = await sqlConnection.connect(
        ip: appDataController.connectCashier.ipAddress.toString(),
        port: appDataController.connectCashier.port.toString(),
        databaseName: appDataController.connectCashier.databaseName.toString(),
        username: appDataController.connectCashier.userName.toString(),
        password: appDataController.connectCashier.password.toString(),
      );
      isConnected = ok;
      _retryAttempt = 0;
      }else{
        ToastWidget.getToast(LocaleKeys.wifi_wrong.tr());
      }
    } catch(e){
      if(!isConnected){
        _healthTimer?.cancel();
      }
      isConnected = false;
      ToastWidget.getToast("خطاء في عنوان ال ip او المنفذ");
    } finally {
      connecting = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<void> connectToServerIos(AppDataController appDataController) async {
    try{
      connecting = true;
      mySQLConnection = await MySQLConnection.createConnection(
        host: appDataController.connectCashier.ipAddress.toString(),
        port: appDataController.connectCashier.port,
        databaseName: appDataController.connectCashier.databaseName.toString(),
        userName: appDataController.connectCashier.userName.toString(),
        password: appDataController.connectCashier.password.toString(),
      );
      await mySQLConnection.connect();
      isConnected = true;
      _retryAttempt = 0;
    } catch(e){
      isConnected = false;
    } finally {
      connecting = false;
      if (!_disposed) notifyListeners();
    }
  }

  /// مؤقت صحي يختبر الاتصال بشكل دوري ويعيده إذا سقط
  void _startHealthMonitor(AppDataController appDataController) {
    _healthTimer?.cancel();
    _healthTimer = Timer.periodic(const Duration(seconds: 10), (_) async {
      final ok = await _ping();
      if (!ok) {
        isConnected = false;
        if (!_disposed) notifyListeners();
        await _reconnect(appDataController);
      }
    });
  }

  /// Ping بسيط: SELECT 1
  Future<bool> _ping() async {
    try {
      if (Platform.isAndroid) {
        final res = await sqlConnection.getData('SELECT 1 as ok');
        print("$res sqlConnection.getData");
        return res.isNotEmpty;
      } else {
        final res = await mySQLConnection.execute('SELECT 1 as ok;');
        return res.rows.isNotEmpty;
      }
    } catch (_) {
      return false;
    }
  }

  /// منطق إعادة الاتصال مع exponential backoff + jitter
  Future<void> _reconnect(AppDataController appDataController) async {
    if (connecting) return;
    connecting = true;
    if (!_disposed) notifyListeners();

    // backoff: 1s, 2s, 4s, 8s... مع حد أقصى 30s + jitter
    final baseDelay = Duration(seconds: min(1 << _retryAttempt, 30));
    final jitterMs = _rand.nextInt(3000); // 0..3s
    final delay = baseDelay + Duration(milliseconds: jitterMs);
    await Future.delayed(delay);

    try {
      if (Platform.isAndroid) {
        sqlConnection = MssqlConnection.getInstance();
        await connectToServer(appDataController);
      } else {
        await connectToServerIos(appDataController);
      }
    } finally {
      if (!isConnected) {
        _retryAttempt = min(_retryAttempt + 1, 10); // لا نكبر بلا نهاية
        // لو فشل، نجرب مرة أخرى تلقائيًا في الدورة القادمة للمؤقت الصحي
      } else {
        _retryAttempt = 0;
      }
      connecting = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<void> closeSqlServer() async {
    try {
      _healthTimer?.cancel();
      if (Platform.isAndroid) {
        sqlConnection.disconnect();
      } else {
        await mySQLConnection.close();
      }
      isConnected=false;
    } catch (_) {}
    if (!_disposed) notifyListeners();
  }

  /// التفاف حول الكتابة: يضمن الاتصال أولًا ويعيد المحاولة مرة واحدة إذا فشل
  Future<void> doInsert(String query, AppDataController appDataController) async {
    try {
      await ensureConnected(appDataController);
      if (Platform.isAndroid) {
        queryData = await sqlConnection.writeData(query);
      } else {
        final res = await mySQLConnection.execute(query);
        queryData = 'affected: ${res.affectedRows}';
      }
    } catch (e) {
      // محاولة ثانية بعد إعادة اتصال فورية
      isConnected = false;
      await _reconnect(appDataController);
      try {
        if (Platform.isAndroid) {
          queryData = await sqlConnection.writeData(query);
        } else {
          final res = await mySQLConnection.execute(query);
          queryData = 'affected: ${res.affectedRows}';
        }
      } catch (e2) {
        queryData = e2.toString();
      }
    }
    if (!_disposed) notifyListeners();
  }

  /// مثال للحصول على بيانات مع ضمان اتصال
  Future<void> getTablesFormServer(AppDataController appDataController) async {
    try {
      await ensureConnected(appDataController);
      final List<Sales> result = await sqlServerDatabaseHelper.retrieveSalesFromDb("SELECT * FROM sma_orders");
      debugPrint("${result.length} result");
      if (result.isNotEmpty) debugPrint("${result.first.toMap()} result");
    } catch (e) {
      print("$e result");
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _healthTimer?.cancel();
    super.dispose();
  }
}
