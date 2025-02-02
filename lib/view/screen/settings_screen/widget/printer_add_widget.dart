
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/app_information_controller/app_data_controller.dart';
import 'package:quroosh_menu/controller/printer_data_controller/printer_controller.dart';

import '../../../../model/t_keys.g.dart';
import '../../../../responsive_layout.dart';
import '../../../widget/shared_components/custom_appbare.dart';

class PrinterScreen extends StatefulWidget {
  const PrinterScreen({Key? key});

  printerScreen createState() => printerScreen();
}

class printerScreen extends State<PrinterScreen> {
  @override
  void initState() {
    super.initState();
    PrinterController printerController=Provider.of(context, listen: false);
    printerController.getAllPrinter();
    printerController.getAllPrinterStream();
  }
  late AppDataController appDataController;

  @override
  Widget build(BuildContext context) {
    appDataController = Provider.of(context);
    return ResponsiveLayout(
        mobileBody: mobileBody(),
        tabletBody:  tabletBody()
    );
  }
  Widget mobileBody(){
    return Scaffold(
        appBar: customAooBare(context:context,title:LocaleKeys.printer_settings.tr(),onTap:(){
          Navigator.pop(context);
        }),
        body:Column(
          children: [
            Expanded(flex:6,child:appDataController.childPrinter)
          ],
        ));
  }
  Widget tabletBody(){
    return  appDataController.childPrinter;
  }
}
