//import 'package:flutter_pos_printer_platform/flutter_pos_printer_platform.dart';

class BluetoothDevicePrint{
  int?  id;
  String?  name ;
  String?  address ;
  int?  type;

  BluetoothDevicePrint({this.id,this.name, this.address, this.type});

  factory BluetoothDevicePrint.fromMap(Map<String, dynamic> json) => BluetoothDevicePrint(
      id: json["id"],
      name: json["name"],
    address: json["address"],
    type: json["type"]);
  Map<String, dynamic> toMap() {
    return {
      "id":id,
      'name': name,
      'address': address,
      "type":type
    };
  }
}
class BluetoothDeviceDrawer{
  String?  name ;
  String?  address ;
  int?  type;
  bool? connected ;

  BluetoothDeviceDrawer({this.name, this.address, this.type,this.connected});

  factory BluetoothDeviceDrawer.fromMap(Map<String, dynamic> json) => BluetoothDeviceDrawer(
      connected: json["connected"],
      name: json["name"],
      address: json["address"],
      type: json["type"]);
  Map<String, dynamic> toMap() {
    return {
      "connected":connected,
      'name': name,
      'address': address,
      "type":type
    };
  }
}

class BluetoothPrinters {
  int? id;
  String? name;
  String? address;
  String? port;
  String? vendorId;
  String? productId;
  bool? isBle;
  bool? addDevices;

  //PrinterType typePrinter;
  bool? state;

  BluetoothPrinters(
      {this.name,
        this.address,
        this.port,
        this.state,
        this.vendorId,
        this.productId,
  //      this.typePrinter = PrinterType.bluetooth,
        this.isBle = false,
        this.addDevices = false});
}

class PdfDevicePrint{
  var id;
  var url;
  var name;
  var model;
  var location;
  var comment;
  var isDefault;
  var isAvailable;


  PdfDevicePrint({this.id,this.url, this.name, this.model, this.location, this.comment,
    this.isDefault, this.isAvailable});

  factory PdfDevicePrint.fromMap(Map<String, dynamic> map) => PdfDevicePrint(
    id: map['id'],
    url: map['url'],
    name: map['name'],
    model: map['model'],
    location: map['location'],
    comment: map['comment'],
    isDefault: map['isDefault']??false,
    isAvailable: map['isAvailable']??false,
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'url': url,
      'name': name,
      'model': model,
      "location":location,
      "comment":comment,
      "isDefault":isDefault?1:0,
      "isAvailable":isAvailable?1:0,
    };
  }
}
