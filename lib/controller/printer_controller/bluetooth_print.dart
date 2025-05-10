import 'dart:async';
import 'package:flutter_pos_printer_platform_image_3/flutter_pos_printer_platform_image_3.dart';
import 'package:quroosh_menu/model/database/database_model/bluetooth_device.dart';

import '../../model/database/database_helper.dart';


class BluetoothPrinter{
  DatabaseHelper databaseHelper=DatabaseHelper();
  var printerManager = PrinterManager.instance;

  Future<void> printGraphics(List<int> bytes,mac,{int type=1}) async {
    try {
      BluetoothDevicePrint bluetoothPrinterInput = BluetoothDevicePrint();
      if (type == 1) {
        List<BluetoothDevicePrint> printerList = await databaseHelper
            .retrieveBluetoothDeviceFromDb(
            'SELECT * FROM pos_printing_bluetooth_device where id = "$mac"');
        bluetoothPrinterInput.address = printerList.first.address;
        bluetoothPrinterInput.name = printerList.first.name;
      } else {
        bluetoothPrinterInput.address = mac.address;
        bluetoothPrinterInput.name = mac.name;
      }
      print("${bluetoothPrinterInput.address} bluetoothPrinterInput.address");
      await printerManager.connect(
          type: PrinterType.bluetooth,
          model: BluetoothPrinterInput(
              name: bluetoothPrinterInput.name,
              address: bluetoothPrinterInput.address.toString(),
              isBle: false,
              autoConnect: false));
      await printerManager.send(type: PrinterType.bluetooth, bytes: bytes);
    } catch (e) {
      print("$e");
    }
  }
}
