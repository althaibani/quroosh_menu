import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:provider/provider.dart';
import 'dart:ui' as UI;

import '../../../../controller/printer_data_controller/printer_controller.dart';



class PrintInvoiceTestWidget  extends StatelessWidget {
  PrintInvoiceTestWidget({Key? key});
  UI.TextDirection direction = UI.TextDirection.ltr;
  late AppDataController appDataController;
  late PrinterController invoiceController;

  @override
  Widget build(BuildContext context) {
    invoiceController= Provider.of(context);
    appDataController= Provider.of(context);
    return Container(
        width: invoiceController.paperWidth,
        color: Colors.white,
        child: Directionality(
            textDirection: direction,
            child: Column(
              children: [
                SizedBox(
                  height: invoiceController.paperHeight,
                ),
                const Divider(
                  color: Colors.black,
                ),
                Container(
                    alignment: Alignment.center,
                    height: invoiceController.paperHeight*1.4,
                    width: invoiceController.paperWidth,
                    child: CachedNetworkImage(
                      placeholder: (context, url) {
                        return Container(
                            height: invoiceController.paperHeight*1.4,
                            width: double.infinity,
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage(
                                        'assets/login_icons/logobar.png'
                                    ),
                                    alignment: Alignment.topCenter
                                )
                            )
                        );
                      },
                      useOldImageOnUrlChange: true,
                      httpHeaders: const {
                        'Access-Control-Allow-Origin': '*',
                      },
                      errorWidget: (context,url, error,){
                        return Container(
                            height: invoiceController.paperHeight*1.4,
                            width: double.infinity,
                            decoration: const BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage(
                                        'assets/login_icons/logobar.png'
                                    ),
                                    alignment: Alignment.topCenter
                                )
                            )
                        );
                      },
                      imageUrl: "",
                      fit: BoxFit.cover,
                    )
                ),
                Container(
                    alignment: Alignment.center,
                    width: double.infinity,
                    child: Column(
                        children: [
                          Text(
                            "فاتورة مبسطة",
                            style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                          ),
                          SizedBox(
                            height: invoiceController.paperHeight/5,
                          ),
                          Container(
                            width: double.infinity,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                            padding: const EdgeInsets.only(top: 3, bottom: 3),
                            child: Text(
                              appDataController.appData.siteName.toString(),
                              textAlign: TextAlign.center,
                              style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                            ),),
                          const Divider(
                            color: Colors.black,
                          ),
                        ])),
                Container(
                    alignment: Alignment.center,

                    width: double.infinity,
                    child: Column(
                        children: [
                          customWidget("Phone", "0000000000",'الهاتف'),
                          customWidget("Vat No", "0000000000", "الرقم الضريبي"),
                          customWidget("CR No",  "0000000000","السجل التجاري",),
                          customWidget2("Date",
                              DateConverter.dateToDateAndTime(DateTime.now()), "التاريخ"),
                          customWidget2("Reference", "0000000000", "المرجع"),
                          customWidget("Seller", "user", "البائع"),
                          customWidget(
                              "Customer", "def",
                              "العميل"),

                        ])),
                const Divider(
                  height: 3,
                  thickness:1.3,
                  color: Colors.black,
                ),
                customWidget(
                  "Invoice No", "1",  "رقم الفاتورة",),
                const SizedBox(height: 5,),
                SizedBox(
                    height: invoiceController.paperHeight*1.3,
                    width: double.infinity,
                    child: Table(
                        border: TableBorder.all(),
                        columnWidths: const {
                          0: FlexColumnWidth(1.7),
                          1: FlexColumnWidth(1.7),
                          2: FlexColumnWidth(1.5),
                          3: FlexColumnWidth(3),
                        },
                        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                        children: <TableRow>[
                          TableRow(
                              decoration: const BoxDecoration(
                                color: Colors.white,
                              ),
                              children: <Widget>[
                                Container(
                                  height: invoiceController.paperHeight*1.3,
                                  alignment: Alignment.center,
                                  margin: const EdgeInsets.only(top: 4, left: 4),
                                  child: Column(
                                    children:  [
                                      Text(
                                        "Total",
                                        style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                      ),
                                      Text(
                                        "الاجمالي",
                                        style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                      ),
                                    ],),

                                ),
                                Container(
                                  height: invoiceController.paperHeight*1.3,
                                  alignment: Alignment.center,
                                  margin: const EdgeInsets.only(top: 4, left: 4),
                                  child: Column(
                                    children:  [
                                      Text(
                                        "UPrice",
                                        style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize/1.2),
                                      ),
                                      Text(
                                        "سعر",
                                        style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize/1.3),
                                      ),
                                    ],),

                                ),
                                Container(
                                  height: invoiceController.paperHeight*1.3,
                                  alignment: Alignment.center,
                                  margin: const EdgeInsets.only(top: 4, left: 4),
                                  child: Column(
                                    children:  [
                                      Text(
                                        "QTY",
                                        style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                      ),
                                      Text(
                                        "العدد",
                                        style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                      ),
                                    ],),

                                ),
                                Container(
                                    height: invoiceController.paperHeight*1.3,
                                    alignment: Alignment.center,
                                    margin: const EdgeInsets.only(top: 4, left: 4),
                                    child: Column(
                                      children:  [
                                        Text(
                                          "Description",
                                          textAlign: TextAlign.left,
                                          style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                        ),
                                        Text(
                                          "الصنف",
                                          textAlign: TextAlign.left,
                                          style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                        ),

                                      ],)),

                              ])
                        ])),
                ListView.builder(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  itemCount: 2,
                  itemBuilder: (context, index) {
                    return Table(
                        border: TableBorder.all(),
                        columnWidths: const {
                          0: FlexColumnWidth(1.7),
                          1: FlexColumnWidth(1.7),
                          2: FlexColumnWidth(1.5),
                          3: FlexColumnWidth(3),
                        },
                        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                        children: <TableRow>[
                          TableRow(
                            decoration: const BoxDecoration(
                              color: Colors.white,
                            ),
                            children: <Widget>[
                              Container(
                                  alignment: Alignment.center,
                                  constraints: BoxConstraints(minHeight:invoiceController.paperHeight),
                                  child: Text(
                                    "1",
                                      style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                    textAlign: TextAlign.center,
                                  )),
                              Container(
                                  alignment: Alignment.center,
                                  constraints: BoxConstraints(minHeight:invoiceController.paperHeight),
                                  child:  Text(
                                    "1",
                                    style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                    textAlign: TextAlign.center,

                                  )),
                              Container(
                                  alignment: Alignment.center,
                                  constraints: BoxConstraints(minHeight:invoiceController.paperHeight),
                                  child: Text(
                                    "1",
                                    style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                    textAlign: TextAlign.center,
                                  )),

                              Container(
                                  alignment: Alignment.center,
                                  constraints: BoxConstraints(minHeight:invoiceController.paperHeight),
                                  margin: EdgeInsets.symmetric(horizontal: 2),
                                  child:
                                  Text(
                                    "item",
                                    style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 5,
                                  )),

                            ],),

                        ]);
                  },
                ),
                const SizedBox(height: 3,),
                customWidget1("Total b tax", "2", "الاجمالي ق الضريبة"),
                customWidget("VAT(15%)",
                    "0", "ضريبةالقيمةالمضافة(15%)"),
                customWidget("Grand Total", "2", "المبلغ المطلوب"),
                customWidget("Paid", "2", "المبلغ المدفوع"),
                customWidget("Payment Status", "paid", "حالة الدفع",),

                const Divider(
                  color: Colors.black,
                ),
                const SizedBox(height: 0),
                PrettyQr(
                  size: invoiceController.paperWidth/2,
                  data: "sdaasdfasdff3434nf",
                  errorCorrectLevel: QrErrorCorrectLevel.M,
                  typeNumber: null,
                  roundEdges: true,
                ),
                const Divider(
                  color: Colors.black,
                ),
                const SizedBox(height: 40,),
              ],
            )
        )
    );
  }

  customWidget(text1, text2, text3,{fontSize,Color? color}) {
    return Container(
        width: invoiceController.paperWidth,
        padding: const EdgeInsets.symmetric(vertical: 1),
        color: color??Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                width: invoiceController.paperWidth/3,
                alignment: Alignment.centerLeft,
                child: Text(
                  text1.toString(),
                  textAlign: TextAlign.left,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                )),
            Container(
                width: invoiceController.paperWidth/3,
                alignment: Alignment.center,
                child: Text(
                  text2.toString(),
                  textAlign: TextAlign.center,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                )),
            Container(
                width: invoiceController.paperWidth/3,
                alignment: Alignment.centerRight,
                child: Text(
                  text3.toString(),
                  textAlign: TextAlign.right,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                )
            ),

          ],
        )
    );
  }
  customWidgetTax(text1, text2, text3,{fontSize,Color? color}) {
    return Container(
        width: invoiceController.paperWidth,
        padding: const EdgeInsets.symmetric(vertical: 1),
        color: color??Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                width: invoiceController.paperWidth/2.5,
                alignment: Alignment.centerLeft,
                child: Text(
                  text1.toString(),
                  textAlign: TextAlign.left,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize/1.2),
                )),
            Container(
                width: invoiceController.paperWidth-invoiceController.paperWidth/1.25,
                alignment: Alignment.center,
                child: Text(
                  text2.toString(),
                  textAlign: TextAlign.center,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize/1.2),
                )),
            Container(
                width: invoiceController.paperWidth/2.5,
                alignment: Alignment.centerRight,
                child: Text(
                  text3.toString(),
                  textAlign: TextAlign.right,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize/1.2),
                )
            ),

          ],
        )
    );
  }
  customWidget1(text1, text2, text3) {
    return Container(
        width: invoiceController.paperWidth,
        padding: const EdgeInsets.symmetric(vertical: 1),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                width: invoiceController.paperWidth/2.9,
                alignment: Alignment.centerLeft,
                child: Text(
                  text1.toString(),
                  textAlign: TextAlign.left,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                )),
            Container(
                width: invoiceController.paperWidth/3.25,
                alignment: Alignment.center,
                child: Text(
                  text2.toString(),
                  textAlign: TextAlign.center,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                )),
            Container(
                width: invoiceController.paperWidth/2.9,
                alignment: Alignment.centerRight,
                child: Text(
                  text3.toString(),
                  textAlign: TextAlign.right,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                )
            ),

          ],
        )
    );
  }

  customWidget2(text1, text2, text3) {
    return Container(
        width: invoiceController.paperWidth,
        padding: const EdgeInsets.symmetric(vertical: 1),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  text1.toString(),
                  textAlign: TextAlign.left,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                )
            ),
            Container(
                alignment: Alignment.center,
                child: Text(
                  text2.toString(),
                  textAlign: TextAlign.center,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                )
            ),
            Container(
                alignment: Alignment.centerRight,
                child: Text(
                  text3.toString(),
                  textAlign: TextAlign.right,
                  style:  getStyle(color: AppColors.blackPrint, fontSize: invoiceController.paperFontSize),
                )
            ),
          ],
        )
    );
  }

}