// Updated UI Only — Logic and Variables Preserved
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/controller/invoice_print_controller/invoice_print_controller.dart';
import 'package:quroosh_menu/services/server/server_new.dart';
import 'package:quroosh_menu/services/sql_server/sql_server.dart';
import 'package:quroosh_menu/view/widget/dialog/dailog_attention.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  bool _showLanguageButtons = false;

  _startDelay() {
    _timer = Timer(const Duration(seconds: 2), () {
      setState(() {
        _showLanguageButtons = true;
      });
    });
  }

  void _onLanguageSelected() {
    goNext();
  }

  goNext() async {
    appDataController = Provider.of(context, listen: false);
    if (appDataController.appData.id == null) {
      context.go('/LoginScreen');
    } else if (appDataController.login) {
      context.go('/OrderTypeScreen');
      if (appDataController.comparisonVersionResult == -1) {
        //dialogUpdateVersion(context,appDataController);
      }
      if (appDataController.subscriptionExpirationAlert == -1) {
        dialogAlertSubscriptionExpiration(context, appDataController);
      }
      if (appDataController.lastTimeSynchronization == -1) {
        dialogCloseSynchronization(context);
      }
    } else {
      context.go('/LoginScreen');
    }
  }

  late AppDataController appDataController;

  @override
  void initState() {
    super.initState();
    appDataController = Provider.of(context, listen: false);
    InvoicePrintController invoicePrintController = Provider.of(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startDelay();
      invoicePrintController.getPrinters();
      if (appDataController.automaticSync!) {
        appDataController.setAutomaticSync();
      }

      if (appDataController.connectCashier.id != null &&
          appDataController.connectCashier.allowConnect) {
        if (appDataController.connectCashier.type == 1) {
          inetSever();
        } else {
          inetSqlSever();
        }
      }
    });
  }

  inetSever() async {
    ServerSocket serverSocket = Provider.of(context, listen: false);
    OrderController orderController = Provider.of(context, listen: false);
    appDataController = Provider.of(context, listen: false);
    if (await NetworkCheckerImplement().getLocalIPAddress() != '') {
      serverSocket.startConnectToServer(appDataController);
      orderController.startCheckOrders(appDataController);
    }
  }

  inetSqlSever() async {
    SqlServerController serverController = Provider.of(context, listen: false);
    serverController.getConnect(appDataController);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: _showLanguageButtons ? _buildLanguageSelection() : _buildSplashContent(),
        ),
      ),
    );
  }

  Widget _buildSplashContent() {
    // Inspired by Screen 13
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          'assets/app_icons/ic_launcher.png',
          width: 150,
          height: 150,
        ),
      ],
    );
  }

  Widget _buildLanguageSelection() {
    // Inspired by Screen 6
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'اختر اللغة',
            style: Theme.of(context).textTheme.displayLarge,
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: _onLanguageSelected,
            style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
              minimumSize: MaterialStateProperty.all(const Size(double.infinity, 64)),
            ),
            child: const Text('عربي'),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _onLanguageSelected,
            style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
              minimumSize: MaterialStateProperty.all(const Size(double.infinity, 64)),
            ),
            child: const Text('English'),
          ),
        ],
      ),
    );
  }
}
