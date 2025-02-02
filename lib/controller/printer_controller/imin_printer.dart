import 'dart:typed_data';
//import 'package:print_imin/print_imin.dart';





class IminPrinterFlutter{
  static Future<void> printImage(Uint8List byte) async {
   // PrintImin iminPrinter=PrintImin();
    //await iminPrinter.initPrinter();
   // await iminPrinter.printSingleBitmap(byte);
   // await iminPrinter.partialCut();
  }
  static Future<void> printImage2(Uint8List byte) async {
    //PrintImin iminPrinter=PrintImin();
    //await iminPrinter.initPrinter();
    //await iminPrinter.printSingleBitmapBlackWhite(byte);
    //await iminPrinter.partialCut();
  }
}
/*
import 'dart:typed_data';
import 'package:print_imin/print_imin.dart';





class IminPrinterFlutter{
  static Future<void> printImage(Uint8List byte) async {
    PrintImin iminPrinter=PrintImin();
    await iminPrinter.initPrinter();
    await iminPrinter.printSingleBitmap(byte);
    await iminPrinter.partialCut();
  }
  static Future<void> printImage2(Uint8List byte) async {
    PrintImin iminPrinter=PrintImin();
    await iminPrinter.initPrinter();
    await iminPrinter.printSingleBitmapBlackWhite(byte);
    await iminPrinter.partialCut();
  }
}

 */