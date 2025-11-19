import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/model/database/database_model/Printers.dart';
import 'dart:ui' as UI;

import 'package:quroosh_menu/model/database/database_model/sale_items.dart';

import '../../../../controller/invoice_print_controller/invoice_print_controller.dart';


class PrintSecondInvoiceWidget  extends StatelessWidget {
  final SecondPrinters secondPrinters;
  final List<SaleItems> invoiceDetailsList;
  final bool cechOrder;
  PrintSecondInvoiceWidget({Key? key, required this.cechOrder,required this.secondPrinters, required this.invoiceDetailsList});

  UI.TextDirection direction = UI.TextDirection.ltr;
  double fontSize=0,width=0,height=0;
  late AppDataController appDataController;
  late InvoicePrintController invoiceController;
  @override
  Widget build(BuildContext context) {
    invoiceController= Provider.of(context);
    appDataController= Provider.of(context);
    width=int.parse(secondPrinters.paper_size.toString())*10;
    fontSize=width/23;
    height=width/9;
    return Container(
        width: width+5,
        decoration:  const BoxDecoration(
          color: Colors.white,
        ),
        child:Directionality(
            textDirection: direction,
            child:Column(
              children: [
                const SizedBox(
                  height: 15,
                ),
                const Divider(
                  color: Colors.black,
                ),
                Container(
                    alignment: Alignment.center,
                    width: double.infinity,
                    child:  PrText(
                      title:
                      secondPrinters.name,
                      textAlign: TextAlign.center,
                      size: fontSize,
                    )
                ),
                const SizedBox(height: 5,),
                Container(
                  alignment: Alignment.center,
                  width: width,
                  child:
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:  [PrText(
                      title:
                      "order",
                      textAlign: TextAlign.right,
                      size: fontSize,
                    ),
                      PrText(
                        title:
                        "محلي",
                        textAlign: TextAlign.right,
                        size: fontSize,
                      ), PrText(
                        title:
                        "طلب",
                        textAlign: TextAlign.right,
                        size: fontSize,
                      ),
                    ],),
                ),
                const SizedBox(height: 5,),
                cechOrder?Container():Container(
                  alignment: Alignment.center,
                  width: width,
                  child:
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      PrText(
                        title:
                        "Order No",
                        textAlign: TextAlign.right,
                        size: fontSize,
                      ),
                      PrText(
                        title:
                        invoiceController.invoice.id!=null?invoiceController.invoice.id.toString():invoiceController.invoice.orderid.toString(),
                        textAlign: TextAlign.right,
                        size: fontSize,
                      ),
                      PrText(
                        title:
                        "رقم الطلب",
                        textAlign: TextAlign.right,
                        size: fontSize,
                      )
                    ],),
                ),
                invoiceController.invoice.table_no!=null?const SizedBox(height: 5,):Container(),
                invoiceController.invoice.table_no!=null?Container(
                  alignment: Alignment.center,
                  width: width,
                  child:
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      PrText(
                        title:
                        "Table No",
                        textAlign: TextAlign.right,
                        size: fontSize,
                      ),
                      PrText(
                        title:
                        invoiceController.invoice.table_no.toString(),
                        textAlign: TextAlign.right,
                        size: fontSize,
                      ),  PrText(
                        title:
                        "رقم الطاولة",
                        textAlign: TextAlign.right,
                        size: fontSize,
                      )
                    ],),
                ):Container(),
                const SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                        alignment: Alignment.centerLeft,
                        child:  PrText(
                          title:
                          "Date",
                          textAlign: TextAlign.right,
                          size: fontSize,
                        )),  Container(
                        alignment: Alignment.center,
                        child:PrText(
                          title:
                          DateFormat("yyyy-MM-dd hh:mm:ss",'en').format(DateTime.parse(invoiceController.invoice.date.toString())).toString(),
                          textAlign: TextAlign.right,
                          size: fontSize,
                        )),  Container(
                        alignment: Alignment.centerRight,
                        child: PrText(
                          title:
                          "التاريخ",
                          textAlign: TextAlign.right,
                          size: fontSize,
                        )),

                  ],),
                const SizedBox(height: 5,),
                SizedBox(
                    height: height*2,
                    child:Table(
                        border: TableBorder.all(),
                        columnWidths:  {
                          0: const FlexColumnWidth(1.5),
                          1: const FlexColumnWidth(1.5),
                          2: const FlexColumnWidth(1.5),
                          3: const FlexColumnWidth(3),
                        },
                        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                        children: <TableRow>[
                          TableRow(
                              decoration:  const BoxDecoration(
                                color: Colors.white,
                              ),
                              children: <Widget>[
                                Container(
                                  height: height*2,
                                  alignment: Alignment.center,
                                  child: Column(
                                    children:  [
                                      PrText(
                                        title:
                                        "Total",
                                        size: fontSize,
                                      ),
                                      PrText(
                                        title:
                                        "الاجمالي",
                                        size: fontSize,
                                      ),],),

                                ),
                                Container(
                                  height: height*2,
                                  alignment: Alignment.center,
                                  child: Column(
                                    children:  [
                                      PrText(
                                        title:
                                        "Price",
                                        size: fontSize,
                                      ),
                                      PrText(
                                        title:
                                        "سعر",
                                        size: fontSize,
                                      ),],),

                                ),
                                Container(
                                  height: height*2,
                                  alignment: Alignment.center,
                                  child: Column(
                                    children:  [
                                      PrText(
                                        title:
                                        "QTY",
                                        size: fontSize,
                                      ),
                                      PrText(
                                        title:
                                        "الكمية",
                                        size: fontSize,
                                      ),],),

                                ),
                                Container(
                                    height: height*2,
                                    alignment: Alignment.center,
                                    margin:  const EdgeInsets.only(top: 4,left: 4),
                                    child: Column(
                                      children:  [
                                        PrText(
                                          title:
                                          "Description",
                                          textAlign: TextAlign.left,
                                          size: fontSize,
                                        ),
                                        PrText(
                                          title:
                                          "وصف الصنف",
                                          textAlign: TextAlign.left,
                                          size: fontSize,
                                        ),

                                      ],)),
                              ])])),
                ListView.builder(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  itemCount:invoiceDetailsList.length,
                  itemBuilder: (context, index) {
                    return Table(
                        border: TableBorder.all(),
                        columnWidths:  {
                          0: const FlexColumnWidth(1.5),
                          1: const FlexColumnWidth(1.5),
                          2: const FlexColumnWidth(1.5),
                          3: const FlexColumnWidth(3),
                        },
                        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                        children: <TableRow>[
                          TableRow(
                              decoration:  const BoxDecoration(
                                color: Colors.white,
                              ),
                              children: <Widget>[
                                Container(
                                  alignment: Alignment.center,
                                  height: height,
                                  child:
                                  PrText(
                                    title:
                                    NumberConverter.convertPriceZero(invoiceDetailsList[index].subtotal),
                                    textAlign: TextAlign.center,
                                    size: fontSize,
                                  ),

                                ),
                                Container(
                                  alignment: Alignment.center,
                                  height: height,
                                  child:
                                  PrText(
                                    title:
                                    NumberConverter.convertPriceZero(invoiceDetailsList[index].unit_price),
                                    textAlign: TextAlign.center,
                                    size: fontSize,
                                  ),
                                ),
                                Container(
                                  alignment: Alignment.center,
                                  height: height,
                                  child:
                                  PrText(
                                    title:
                                    invoiceDetailsList[index].unit_quantity.toString(),
                                    textAlign: TextAlign.center,
                                    size: fontSize,
                                  ),
                                ),
                                Container(
                                  alignment: Alignment.centerRight,
                                  child:  Column(
                                      crossAxisAlignment:CrossAxisAlignment.end,
                                      children: [
                                    PrText(
                                      title:
                                      invoiceDetailsList[index].product_name.toString(),
                                      textAlign: TextAlign.right,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      size: fontSize,
                                    ),
                                        if (invoiceDetailsList[index].modifiers != null &&
                                            invoiceDetailsList[index].modifiers!.isNotEmpty)
                                          Divider(
                                            color: Colors.black,
                                          ),
                                        if (invoiceDetailsList[index].modifiers != null &&
                                            invoiceDetailsList[index].modifiers!.isNotEmpty)
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: invoiceDetailsList[index].modifiers!.map((m) {
                                              return Padding(
                                                padding: const EdgeInsets.only(top: 1),
                                                child: PrText(
                                                  title: "${m.qun} x ${m.name}",
                                                  textAlign: TextAlign.right,
                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                  size: fontSize,
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                        invoiceDetailsList[index].comment!=null&&invoiceDetailsList[index].comment!=''?Divider(
                                    color: Colors.black,
                                  ):Container(),
                                        invoiceDetailsList[index].comment!=null&&invoiceDetailsList[index].comment!=''?Row(
                                          mainAxisAlignment:MainAxisAlignment.end,
                                          children: [
                                            Expanded(flex: 2,child: PrText(
                                              title:
                                              invoiceDetailsList[index].comment.toString(),
                                              textAlign: TextAlign.right,
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              size: fontSize,
                                            ),
                                            ),
                                            Expanded(flex: 1,child: PrText(
                                              title:
                                              " :ملاحظة",
                                              textAlign: TextAlign.right,
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              size: fontSize/1.5,
                                            ),
                                            )
                                          ],
                                        ):Container()
                                  ]),
                                ),
                              ])
                        ]);
                  },
                ),
                const SizedBox(height: 5,),
                Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  child:
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      Text(
                        "${invoiceDetailsList.length}",
                        style:  TextStyle(color: Colors.black,
                            fontFamily: "TS-Safaa",
                            fontSize:fontSize,
                            fontWeight: FontWeight.w500),
                      ),
                      Text(
                        "  :العنصر",
                        style: TextStyle(color: Colors.black,
                          fontFamily: "TS-Safaa", fontWeight: FontWeight.w500,
                          fontSize:fontSize
                          ,),
                      ), ],),
                ),
                invoiceController.invoice.note.toString()=="null"?Container():Column(children: [
                  const Divider(
                    color: Colors.black,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment:CrossAxisAlignment.center ,
                    children: [

                      Container(
                          width: (width)/2,
                          alignment: Alignment.centerLeft,
                          child:  Text(
                            invoiceController.invoice.note.toString(),
                            textAlign: TextAlign.left,
                            style: TextStyle(color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontFamily: "TS-Safaa",
                                fontSize: fontSize
                            ),
                          )),
                      Container(
                          width: (width)/2,
                          alignment: Alignment.centerRight,
                          child:  PrText(
                            title:
                            "الملاحظة",
                            textAlign: TextAlign.right,
                            size: fontSize,
                          )),
                    ],),
                  const SizedBox(height: 2),]),
                invoiceController.invoice.note.toString()=="null"?Container():const Divider(
                  color: Colors.black,
                ),
                const SizedBox(height: 25)
              ],
            )
        )
    );
  }

}