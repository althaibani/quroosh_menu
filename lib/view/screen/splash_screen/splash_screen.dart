import 'dart:io';

import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../controller/invoice_print_controller/invoice_print_controller.dart';
import '../../../responsive_layout.dart';
import '../../../services/server/server_new.dart';
import '../../../services/sql_server/sql_server.dart';
import '../../widget/dialog/dailog_attention.dart';
import '../login_screen/login_screen.dart';
import '../menu_screen/menu_screen.dart';


class SplashScreen extends StatefulWidget {

  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  _startDelay() {
    _timer = Timer(const Duration(seconds: 2), goNext);
  }

  goNext()async{
    appDataController=Provider.of(context,listen: false);
    if(appDataController.appData.id==null){
      context.go('/LoginScreen');
    }
    else if(appDataController.login){
      context.go('/MenuScreen');
      if(appDataController.comparisonVersionResult==-1){
        //dialogUpdateVersion(context,appDataController);
      }
      if(appDataController.subscriptionExpirationAlert==-1){
        dialogAlertSubscriptionExpiration(context,appDataController);
      }
      if(appDataController.lastTimeSynchronization==-1){
        dialogCloseSynchronization(context);
      }

    }else{
      context.go('/LoginScreen');
    }
}


  late AppDataController appDataController;

  @override
  void initState() {
    super.initState();
    appDataController=Provider.of(context,listen: false);
    //appDataController.getAppData();
    InvoicePrintController invoicePrintController=Provider.of(context, listen: false);
    startAnimation();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      invoicePrintController.getPrinters();
      if (appDataController.automaticSync!) {
        appDataController.setAutomaticSync();
      }
    });
  }

  inetSever()async{
    ServerSocket serverSocket=Provider.of(context, listen: false);
    OrderController orderController = Provider.of(context,listen: false);
    appDataController = Provider.of(context,listen: false);
    if (await NetworkCheckerImplement().getLocalIPAddress()!='') {
      serverSocket.startConnectToServer(appDataController);
      orderController.startCheckOrders(appDataController);
    }
  }
  inetSever2()async{
    ServerSocket serverSocket=Provider.of(context, listen: false);
    OrderController orderController = Provider.of(context,listen: false);
    if (await NetworkCheckerImplement().getLocalIPAddress()!='') {
//      ServerSocket22().sendg();
    }
  }
  inetSqlSever()async{
    SqlServerController serverController=Provider.of(context, listen: false);
    if(Platform.isAndroid){
      serverController.connectToServerIos(appDataController);

    }else{
      serverController.connectToServerIos(appDataController);
    }
    //serverController.connectToServer(appDataController);
  }
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  bool animate = false;
  Future startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() { animate = true; });
    await Future.delayed(const Duration(milliseconds: 1000));
    //RouteHelper.getPage( MyAppPrintTest(),context);
    goNext();
    print("${appDataController.connectCashier.type} appDataController.connectCashier.type");
    if(appDataController.connectCashier.id!=null&& appDataController.connectCashier.allowConnect){
      if(appDataController.connectCashier.type==1){
        inetSever();
      }else{
        inetSqlSever();
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation= MediaQuery.of(context).orientation == Orientation.landscape;
    return Scaffold(
      body: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 1600),
            top: animate ? size.height/4 : -30,
            left: animate ? size.height/10 : -30,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 1600),
              opacity: animate ? 1 : 0,
              child:  SizedBox(
                width: size.width/1.5,
                child: Image(image: AssetImage('assets/login_icons/Quroosh.png')),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 2000),
            top: size.height/1.5,
            left: animate ? isOrientation?size.width/3:size.width/4.5 : -80,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 2000),
              opacity: animate ? 1 : 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                      padding:  EdgeInsets.symmetric(horizontal:size.width*0.1),
                      child:Text(
                    "ARKAN",
                    style: Theme.of(context).textTheme.headlineMedium,
                  )),
              Text(
                    "Waiter",
                    style: TextStyle(
                        fontFamily: "TS-Safaa",
                        foreground: Paint()
                          ..shader =  LinearGradient(
                            colors: <Color>[
                              AppColors.purpleColor,
                              AppColors.purpleColor,
                            ],
                          ).createShader(
                              const Rect.fromLTWH(
                                  10.0, 10.0, 200.0, 200.0)),
                        fontSize: isOrientation?size.width * 0.04:size.height * 0.04,
                        fontWeight: FontWeight.w400
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
