import 'dart:io';
import 'package:flutter/foundation.dart';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/controller/invoice_print_controller/invoice_print_controller.dart';
import 'package:quroosh_menu/controller/printer_controller/bluetooth_print.dart';
import 'package:quroosh_menu/controller/printer_controller/generator_bytes.dart';
import 'package:quroosh_menu/controller/printer_controller/sanomi_printer.dart';
import 'package:quroosh_menu/controller/printer_controller/wifi_printer.dart';
import 'package:quroosh_menu/model/database/database_model/printing_stream_categories_and_products.dart';
import 'package:quroosh_menu/model/database/database_model/sale_items.dart';
import 'package:screenshot/screenshot.dart';
import '../../../controller/printer_controller/bluetooth_print_2.dart';
import '../../../controller/printer_controller/imin_printer.dart';
import 'widget_printer/print_second_invoice_widget.dart';




class PrintScreen extends StatefulWidget {
  const PrintScreen({Key? key}) : super(key: key);
  printScreen createState() => printScreen();

}

class printScreen extends State<PrintScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {

    });
  }


  ScreenshotController screenshotController = ScreenshotController();
  ScreenshotController screenshotController2 = ScreenshotController();
  FocusNode focusNode = FocusNode();
  final GlobalKey<RefreshIndicatorState> riKey1 = GlobalKey<RefreshIndicatorState>();
  final GlobalKey<RefreshIndicatorState> riKey2 = GlobalKey<RefreshIndicatorState>();
  late InvoicePrintController invoiceController;
  late AppDataController appDataController;
  BluetoothPrinter bluetoothPrinter=BluetoothPrinter();
  BluetoothPrinter2 bluetoothPrinter2=BluetoothPrinter2();
  late double pixelRatio;
  bool canPrint=true;
  @override
  Widget build(BuildContext context) {
    pixelRatio = MediaQuery.of(context).devicePixelRatio;
    Size size = MediaQuery.of(context).size;
    invoiceController= Provider.of(context);
    appDataController= Provider.of(context);
    return WillPopScope(
        onWillPop: () async{
          restData();
          return Future.value(true);
        },
        child: Scaffold(
            backgroundColor: Colors.white,
            appBar: customAooBare(context:context,title:LocaleKeys.invoice_preview.tr(),onTap:()async{
              restData();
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

                                 Divider(
                                  color: Colors.grey.shade400,
                                  thickness: 3,
                                ),

                                ListView.builder(
                                    shrinkWrap: true,
                                    key: riKey1,
                                    scrollDirection: Axis.vertical,
                                    itemCount: invoiceController
                                        .secondPrintersList.length,
                                    itemBuilder: (context, index) {
                                      return Column(
                                          crossAxisAlignment: CrossAxisAlignment
                                              .center,
                                          mainAxisAlignment: MainAxisAlignment
                                              .center,
                                          children: [
                                            SingleChildScrollView(
                                                scrollDirection: Axis
                                                    .horizontal,
                                                child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment
                                                        .center,
                                                    mainAxisAlignment: MainAxisAlignment
                                                        .center,
                                                    children: [
                                                      Screenshot(
                                                        controller: invoiceController
                                                            .screenshotList[index],
                                                        child: PrintSecondInvoiceWidget(
                                                          secondPrinters: invoiceController
                                                              .secondPrintersList[index],
                                                          cechOrder:false,
                                                          invoiceDetailsList: invoiceController
                                                              .invoiceItemsList,),
                                                      )
                                                    ]
                                                ))
                                          ]);
                                    }),


                                ListView.builder(
                                    shrinkWrap: true,
                                    key: riKey2,
                                    scrollDirection: Axis.vertical,
                                    itemCount: invoiceController
                                        .allSecondPrintersList.length,
                                    itemBuilder: (context, index) {
                                      List<SaleItems> invoiceItemsList = [
                                      ];
                                      List<PrintingStreamProducts> printingStreamProductsList = invoiceController.printingStreamProductsList.where((item) =>
                                          item.streamID.toString().toLowerCase().contains(invoiceController.allSecondPrintersList[index].id.toString().toLowerCase())).toList();
                                      List<PrintingStreamCategories> printingStreamCategoriesList = invoiceController.printingStreamCategoriesList.where((item) =>
                                          item.streamID.toString().toLowerCase().contains(invoiceController.allSecondPrintersList[index].id.toString().toLowerCase())).toList();
                                      for (var item in invoiceController.invoiceItemsList) {
                                        List<
                                            PrintingStreamCategories> printingStreamCategoriesList2 = printingStreamCategoriesList
                                            .where((items) =>
                                        items.categoryID.toString()
                                            .toLowerCase() ==
                                            item.category_name
                                                .toString()
                                                .toLowerCase())
                                            .toList();
                                        if (printingStreamCategoriesList2
                                            .isNotEmpty) {
                                          invoiceItemsList.add(item);
                                        }
                                      }
                                      for (var item in invoiceController.invoiceItemsList) {
                                        List<
                                            PrintingStreamProducts> printingStreamProductsList2 = printingStreamProductsList
                                            .where((items) =>
                                        items.productId.toString()
                                            .toLowerCase() ==
                                            item.product_id.toString()
                                                .toLowerCase())
                                            .toList();
                                        if (printingStreamProductsList2
                                            .isNotEmpty) {
                                          if (!invoiceItemsList
                                              .contains(item)) {
                                            invoiceItemsList.add(item);
                                          }
                                        }
                                      }
                                      if(invoiceItemsList.isEmpty){
                                        WidgetsBinding.instance.addPostFrameCallback((_) {
                                          invoiceController.setSecondPrinterEmpty(index,false);
                                        });
                                      }else{
                                        WidgetsBinding.instance.addPostFrameCallback((_) {
                                          invoiceController.setSecondPrinterEmpty(index,true);
                                        });
                                      }
                                      return invoiceItemsList
                                          .isNotEmpty ? Column(
                                          crossAxisAlignment: CrossAxisAlignment
                                              .center,
                                          mainAxisAlignment: MainAxisAlignment
                                              .center,
                                          children: [
                                            SingleChildScrollView(
                                                scrollDirection: Axis
                                                    .horizontal,
                                                child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment
                                                        .center,
                                                    mainAxisAlignment: MainAxisAlignment
                                                        .center,
                                                    children: [
                                                      Screenshot(
                                                        controller: invoiceController
                                                            .allScreenshotList[index],
                                                        child: PrintSecondInvoiceWidget(
                                                          secondPrinters: invoiceController
                                                              .allSecondPrintersList[index],
                                                          cechOrder:false,
                                                          invoiceDetailsList: invoiceItemsList,),
                                                      )
                                                    ]
                                                ))
                                          ]) : Container();
                                    }),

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
                                              if(canPrint){
                                                await onTapPrint();
                                              }
                                              },
                                            child: Container(
                                              alignment: Alignment.center,
                                              width: size.width /1.1,
                                              height: (size.height * 0.14) / 2,
                                              decoration: BoxDecoration(
                                                  color: AppColors.purpleColor,
                                                  borderRadius: BorderRadius
                                                      .circular(8)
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

  restData()async{
    await Future.delayed(Duration(milliseconds: 300));
    context.go("/MenuScreen");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      invoiceController.restData();
    });
}

  onTapPrint() async {
    if (invoiceController.secondPrintersList.isNotEmpty||invoiceController.allSecondPrintersList.isNotEmpty) {
      setState(() {
        canPrint=false;
      });
      await printSecondPrinter();
      restData();
    } else {
      ToastWidget.getToastModel(LocaleKeys.Please_select_printer_type.tr(), context);
    }
  }

  Future<void> printSecondPrinter() async {

    for (var item in invoiceController.secondPrintersList) {
      var index = invoiceController.secondPrintersList.indexOf(item);
      Uint8List? image = await invoiceController.screenshotList[index].capture(pixelRatio:pixelRatio);
      await selectPrintType(int.parse(item.type.toString()), image!, item.ip_address,0);
    }

    for (var item in invoiceController.allSecondPrintersList) {
      if(item.print){
        var index = invoiceController.allSecondPrintersList.indexOf(item);
        Uint8List? image = await invoiceController.allScreenshotList[index].capture(pixelRatio:pixelRatio);
        await selectPrintType(int.parse(item.type.toString()), image!, item.ip_address,0);
      }
    }
  }

  Future<void> selectPrintType(int type, Uint8List image, printerIp,int invoiceType) async {
    if (type == 1) {
      List<int>? bytes= await GeneratorBytes.getGraphicsTicket(image, 80);
      await WifiPrinter.testPrinter(printerIp.toString(), bytes!, context);
    } else if (type == 2) {
      List<int>? bytes= await GeneratorBytes.getGraphicsTicket(image, 80);
      await BluetoothPrinter().printGraphics(bytes, printerIp);
    }  else if (type == 3) {
      await SanomiPrinter.SanmiPrint(image!);
    }else if (type == 4) {
      await IminPrinterFlutter.printImage(image!);
    }else if (type == 5) {
      List<int>? bytes= await GeneratorBytes.getGraphicsTicket(image, 80);
      await BluetoothPrinter2().printGraphics(bytes,printerIp);
    }
  }

}

