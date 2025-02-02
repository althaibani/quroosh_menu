import 'dart:developer';
import 'dart:io';

import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:quroosh_menu/controller/printer_data_controller/printer_controller.dart';
import 'package:quroosh_menu/root/root_management.dart';
import 'package:quroosh_menu/services/notifications/notifications_waiter.dart';
import 'package:quroosh_menu/services/sql_server/sql_server.dart';
import 'package:quroosh_menu/style/theme.dart';
import 'package:quroosh_menu/view/screen/login_screen/login_screen.dart';
import 'package:quroosh_menu/view/screen/menu_screen/menu_screen.dart';
import 'package:quroosh_menu/view/screen/splash_screen/splash_screen.dart';
import 'package:quroosh_menu/workmanager_callback.dart';
import 'package:flutter/services.dart';
import 'package:responsive_builder/responsive_builder.dart' as res;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:workmanager/workmanager.dart';
import 'controller/helper/core_export.dart';
import 'controller/invoice_print_controller/invoice_print_controller.dart';
import 'services/remoteData/remote_data_source.dart';
import 'model/database/database_helper.dart';



void main() async{

  WidgetsFlutterBinding.ensureInitialized();
  await RemoteDataSource.initialDio();
  DatabaseHelper _databaseHelper= DatabaseHelper();
  await EasyLocalization.ensureInitialized();
  configLoading();
  if ((defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.linux) && !kIsWeb) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    await _databaseHelper.initializeRestaurantDb();

  }else{
    HttpOverrides.global = new MyHttpOverrides();
    await _databaseHelper.initializeRestaurantDb();
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false,
    );
    await SystemChrome.setPreferredOrientations([]);
    await Workmanager().cancelAll();
  }
  SharedPreferences preferences = await SharedPreferences.getInstance();
//  List categoriesList1 = await _databaseHelper.retrieveAnySELECTItemFromDb("DELETE FROM sma_coupons_code"
//      " WHERE id NOT IN (SELECT MIN(id) FROM sma_coupons_code GROUP BY coupon_id, coupon_code);");
//  await _databaseHelper.deleteTableDataDb('sma_coupons_code');
  List categoriesList = await _databaseHelper.retrieveAnySELECTItemFromDb('SELECT * FROM sma_product_variants ');
  print(categoriesList.toString());
//  log(categoriesList1.toString());
  NotificationService().initNotification();
  NotificationService().configureSelectNotificationSubject();

  runApp(EasyLocalization(
      supportedLocales: const [Locale('ar', "EG"),Locale('en', 'US')],
      startLocale:  const Locale('ar', "EG"),
      path: "assets/translations",
      child: ArkanWaiter(preferences: preferences)));
}

class ArkanWaiter extends StatelessWidget with RouteAware {
  final SharedPreferences? preferences;

  const ArkanWaiter({Key? key, this.preferences});


  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AppDataController>(
        create: (_) =>
            AppDataController(sharedPreferences: preferences!),
        child: ChangeNotifierProvider<ServerSocket>(
            create: (_) => ServerSocket(),
            child: ChangeNotifierProvider<SqlServerController>(
                create: (_) => SqlServerController(),
                child: ChangeNotifierProvider<OrderController>(
                    create: (_) => OrderController(),
                    child: ChangeNotifierProvider<CustomerController>(
                        create: (_) => CustomerController(),
                        child: ChangeNotifierProvider<
                            DatabaseSyncController>(
                            create: (_) => DatabaseSyncController(),
                            child: ChangeNotifierProvider<
                                PrinterController>(
                                create: (_) => PrinterController(),
                                child: ChangeNotifierProvider<
                                    InvoicePrintController>(
                                    create: (_) => InvoicePrintController(),
                                    child: ChangeNotifierProvider<
                                        CartController>(
                                        create: (_) => CartController(),
                                        child: ChangeNotifierProvider<
                                            ProductsController>(
                                            create: (_) =>
                                                ProductsController(),
                                            child: res.ResponsiveApp(

                                              builder: (context) {
                                                return MaterialApp.router(
                                                  routerConfig: goRouter,
                                                  scrollBehavior: AppScrollBehavior(),
                                                  localizationsDelegates: context
                                                      .localizationDelegates,
                                                  supportedLocales: context
                                                      .supportedLocales,
                                                  locale: context.locale,
                                                  title: 'Arkan Menu',
                                                  debugShowCheckedModeBanner: false,
                                                  theme: AppTheme.theme,
                                                  builder: EasyLoading.init(),
                                                  // home: const LoginScreen(),
                                                );
                                              },
                                            )
                                        )
                                    )
                                )
                            )
                        )
                    )
                )
            )
        )
    );
  }
}




class AppScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
  };
}
class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}


