import 'dart:convert';
import 'dart:io';
import 'package:html/parser.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:quroosh_menu/model/database/database_helper.dart';
import 'package:quroosh_menu/model/database/database_model/Printers.dart';
import 'package:quroosh_menu/model/database/database_model/companies.dart';
import 'package:quroosh_menu/model/database/database_model/printing_stream_categories_and_products.dart';
import 'package:quroosh_menu/model/database/database_model/sale_items.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';
import 'package:screenshot/screenshot.dart';
import 'package:table_calendar/table_calendar.dart';




class InvoicePrintController with ChangeNotifier {
  final DatabaseHelper _databaseHelper=DatabaseHelper();
  List<SaleItems> invoiceItemsList = [];
  int rowSize=10;
  Sales invoice=Sales(salesDiscount: true);
  double paperSize = 20;
  double paperWidth = 20*10;
  double paperHeight = 200/23;
  double paperFontSize = 20/9;
  List<SecondPrinters> secondPrintersList=[];
  List<SecondPrinters> allSecondPrintersList=[];
  List<PrintingStreamCategories> printingStreamCategoriesList=[];
  List<PrintingStreamProducts> printingStreamProductsList=[];
  List<ScreenshotController> screenshotList=[];
  List<ScreenshotController> allScreenshotList=[];


  setPaperSize(value){
    paperSize=value;
    paperWidth=paperSize*10;
    paperFontSize=paperWidth/23;
    paperHeight=paperWidth/9;
    notifyListeners();
  }

  setInvoiceDataForPrint({required Sales sales,required List<SaleItems> invoiceItems,})async{
    invoice=Sales.fromMap(sales.toMap());
    invoiceItemsList=invoiceItems.map((e) => SaleItems.fromMap(e.toMap())).toList();
    if(secondPrintersList.isEmpty&&allSecondPrintersList.isEmpty){
      getPrinters();
    }
    notifyListeners();
  }



  getPrinters() async {
    await _databaseHelper.retrieveAnySELECTItemFromDb("DELETE FROM pos_printing_stream WHERE rowid NOT IN ( SELECT MIN(rowid) FROM pos_printing_stream GROUP BY printerID );");
    secondPrintersList = await _databaseHelper.retrieveSecondPrintersFromDb('SELECT * FROM sma_printers,pos_printing_stream where sma_printers.id=pos_printing_stream.printerID and SecondPrinter =1 and allcategories=1');
    allSecondPrintersList = await _databaseHelper.retrieveSecondPrintersFromDb('SELECT * FROM sma_printers,pos_printing_stream where sma_printers.id=pos_printing_stream.printerID and SecondPrinter =1 and allcategories=0');
    printingStreamCategoriesList = await _databaseHelper.retrievePrintingStreamCategoriesFromDb('SELECT streamID,categoryID FROM pos_printing_stream a,pos_printing_stream_categories b where a.id =b.streamID and a.allcategories=0');
    printingStreamProductsList = await _databaseHelper.retrievePrintingStreamProductsFromDb('SELECT streamID,productId FROM pos_printing_stream a,pos_printing_stream_products b where a.id =b.streamID and a.allcategories=0');
    screenshotList.length=0;
    allScreenshotList.length=0;
    for(var item in secondPrintersList){
      if (item.type == "WiFi Printer" || item.type == "طابعة واي فاي") {
        item.type=1;
      }
      else if (item.type == "Bluetooth Printer" ||item.type ==  "طابعة بلوتوث") {
        item.type=2;
      }
      else if (item.type == "Sunmi Printer" || item.type ==  "طابعة سنومي") {
        item.type=3;
      }
      else if (item.type == "imin Printer" || item.type ==  "طابعة imin") {
        item.type=4;
      }else{
        item.type=5;
      }
      screenshotList.add(ScreenshotController());
    }
    for(var item in allSecondPrintersList){
      if (item.type == "WiFi Printer" || item.type == "طابعة واي فاي") {
        item.type=1;
      }
      else if (item.type == "Bluetooth Printer" ||item.type ==  "طابعة بلوتوث") {
        item.type=2;
      }
      else if (item.type == "Sunmi Printer" || item.type ==  "طابعة سنومي") {
        item.type=3;
      }
      else if (item.type == "imin Printer" || item.type ==  "طابعة imin") {
        item.type=4;
      }else{
        item.type=5;
      }
      allScreenshotList.add(ScreenshotController());
    }
    notifyListeners();
  }
  setPrinterType(Printers item){
    if (item.type == "WiFi Printer" || item.type == "طابعة واي فاي") {
      item.type=1;
    }
    else if (item.type == "Bluetooth Printer" ||item.type ==  "طابعة بلوتوث") {
      item.type=2;
    }
    else if (item.type == "Sunmi Printer" || item.type ==  "طابعة سنومي") {
      item.type=3;
    }
    else if (item.type == "imin Printer" || item.type ==  "طابعة imin") {
      item.type=4;
    }else{
      item.type=5;
    }
  }

  setSecondPrinterEmpty(int index,bool value){
    allSecondPrintersList[index].print=value;
    notifyListeners();
  }

  restData({bool rePrint=false}){
    invoiceItemsList = [];
    invoice=Sales(salesDiscount: true);
    notifyListeners();
  }
}