import 'dart:convert';
import 'dart:typed_data';

import 'package:maxx_sunmi_printer/maxx_sunmi_printer.dart';


class SanomiPrinter{

  static  Future<void> SanmiPrint(Uint8List byte) async {
    await MaxxSunmiPrinter.initializePrinter();
    String base64String = base64Encode(byte);
    await MaxxSunmiPrinter.printImage(base64String);
    await MaxxSunmiPrinter.cutPaper();
    await MaxxSunmiPrinter.openCashBoxDrawer();
  }
}
