
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/controller/printer_controller/bluetooth_print.dart';
import 'package:quroosh_menu/controller/printer_data_controller/printer_controller.dart';
import 'package:screenshot/screenshot.dart';

import '../../../controller/printer_controller/bluetooth_print_2.dart';
import '../../../controller/printer_controller/generator_bytes.dart';
import '../../../controller/printer_controller/imin_printer.dart';
import '../../../controller/printer_controller/sanomi_printer.dart';
import '../../../controller/printer_controller/wifi_printer.dart';
import '../../widget/shared_components/custom_appbare.dart';
import 'widget_printer/print_invoice_test_widget.dart';



class PrintTestScreen extends StatelessWidget {
  PrintTestScreen({Key? key});

  ScreenshotController screenshotController = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    AppDataController appDataController= Provider.of(context);
    PrinterController printerController= Provider.of(context);
    return WillPopScope(
        onWillPop: () {
          Navigator.pop(context);
          return Future.value(true);
        },
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: customAooBare(context:context,title:LocaleKeys.test_print.tr(),onTap:()async{
              Navigator.pop(context);
            }),
            body: Stack(
                alignment: Alignment.center,
                children: [
                  Stack(
                    children: [

                      SizedBox(width: size.width,
                          height: size.height * 0.8,
                          child:
                          SingleChildScrollView(
                            child: InkWell(
                              onTap: () {}, child: Column(
                              crossAxisAlignment: CrossAxisAlignment
                                  .center,
                              mainAxisAlignment: MainAxisAlignment
                                  .center,
                              children: [
                                SizedBox(
                                  width: size.width*0.8,
                                  child: Slider(
                                    value: printerController.paperSize,
                                    max: 100,
                                    divisions: 100,
                                    activeColor:Colors.blue,
                                    inactiveColor:Colors.blue.shade100,
                                    thumbColor:Colors.blue,
                                    label: printerController.paperSize.round().toString(),
                                    onChanged: (double value) {
                                      printerController.setPaperSizeTest(value);
                                    },
                                  ),
                                ),
                                SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment
                                          .center,
                                      mainAxisAlignment: MainAxisAlignment
                                          .center,
                                      children: [
                                        Screenshot(
                                            controller: screenshotController,
                                            child: PrintInvoiceTestWidget()
                                        ),
                                      ],)),


                              ],
                            ),
                            ),
                          )),

                      Column(
                        children: [
                          Expanded(child: Container(
                          )),
                          Container(
                              width: size
                                  .width,
                              height: size.height * 0.1,
                              alignment: Alignment.center,
                              padding: EdgeInsets.only(left: size.width * 0.005,
                                  right: size.width * 0.005),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                      color: Colors.black54,
                                      width: size.width * 0.003)),
                              child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.end,
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceAround,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .center,
                                      children: [
                                        InkWell(
                                            onTap: () async {
                                              double pixelRatio = MediaQuery.of(context).devicePixelRatio;
                                              Uint8List? image = await screenshotController.capture(pixelRatio: pixelRatio);
                                              if(printerController.printerTypeValue.id==1){
                                                List<int> bytes=await GeneratorBytes.getGraphicsTicket(image!, appDataController.pageSize);
                                                await WifiPrinter.testPrinter(printerController.ipAddressController.text, bytes, context);
                                              }else if(printerController.printerTypeValue.id==2){
                                                List<int> bytes=await GeneratorBytes.getGraphicsTicket(image!, 80);
                                                await BluetoothPrinter().printGraphics(bytes, printerController.bluetoothDevicePrint,type: 2);
                                              }else if(printerController.printerTypeValue.id==3){
                                                await SanomiPrinter.SanmiPrint(image!);
                                              }else if(printerController.printerTypeValue.id==4){
                                                await IminPrinterFlutter.printImage2(image!);
                                              }else if(printerController.printerTypeValue.id==5){
                                                List<int> bytes=await GeneratorBytes.getGraphicsTicket(image!, 80);
                                                await BluetoothPrinter2().printGraphics(bytes,printerController.bluetoothDevicePrint,type: 2);
                                              }else{
                                                ToastWidget.getToastModel(LocaleKeys.Please_select_printer_type.tr(), context);
                                              }
                                            },
                                            child: Container(
                                              alignment: Alignment.center,
                                              width: size.width / 2.2,
                                              height: (size.height * 0.14) / 2,
                                              decoration: BoxDecoration(
                                                  color: AppColors.purpleColor,
                                                  borderRadius: BorderRadius.circular(8)
                                              ),
                                              child: ARText(title: LocaleKeys.print.tr(), size: PSize.large),
                                            )
                                        ),

                                      ],
                                    ),
                                  ]))
                        ],)
                    ],
                  )
                ]))
    );
  }


}
