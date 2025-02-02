import 'dart:async';
import 'dart:typed_data';
import 'package:quroosh_menu/model/database/database_model/bluetooth_device.dart';

import '../../model/database/database_helper.dart';
import 'package:flutter_simple_bluetooth_printer/flutter_simple_bluetooth_printer.dart';



class BluetoothPrinter2{
  DatabaseHelper databaseHelper=new DatabaseHelper();

  Future<void> printGraphics(List<int> bytes, mac,{int type=1}) async {

    var bluetoothManager = FlutterSimpleBluetoothPrinter.instance;
    try {
      BluetoothDevicePrint bluetoothPrinterInput=BluetoothDevicePrint();
      if(type==1){
        List<BluetoothDevicePrint> printerList = await databaseHelper.retrieveBluetoothDeviceFromDb('SELECT * FROM pos_printing_bluetooth_device where id = "$mac"');
        if(printerList.isNotEmpty){
        bluetoothPrinterInput.address=printerList.first.address;
        bluetoothPrinterInput.name=printerList.first.name;
        }else{
          print("ooooooooooooooooo");
        }
      }else{
        bluetoothPrinterInput.address=mac.address;
        bluetoothPrinterInput.name=mac.name;
      }
      var _isConnected = await bluetoothManager.connect(address: bluetoothPrinterInput.address.toString(),isBLE: false);
      print("$_isConnected _isConnected");
      if(_isConnected){
        //String base64String = base64Encode(bytes);
        //await bluetoothManager.writeText(base64String);
        await bluetoothManager.writeRawData(Uint8List.fromList(bytes));
      }
    } on BTException catch (e) {
      print(e);
    }
  }


}
