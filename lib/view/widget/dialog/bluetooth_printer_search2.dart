import 'dart:async';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_pos_printer_platform_image_3/flutter_pos_printer_platform_image_3.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/bluetooth_device.dart';
import 'package:quroosh_menu/view/widget/shared_components/custom_texts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../controller/printer_data_controller/printer_controller.dart';
import '../../../model/t_keys.g.dart';
import '../../../style/app_style.dart';
import '../shared_components/custom_appbare.dart';


class BluetoothPrinterSearch extends StatefulWidget {

  @override
  _BluetoothPrinterSearch createState() => _BluetoothPrinterSearch();
}

class _BluetoothPrinterSearch extends State<BluetoothPrinterSearch> {
  static final snackBarKeyB = GlobalKey<ScaffoldMessengerState>();
  SharedPreferences? prefs;
  List<BluetoothDevice> _connectedDevices= [];
  List<ScanResult> _scanResults = [];
  final printerName = TextEditingController();
  String formattedMacAddress = '';
  final macAddressMask = '##:##:##:##:##:##';
  final printerMac = TextEditingController();
  late StreamSubscription<List<ScanResult>> _scanResultsSubscription;
  String tips = 'no device connect';
  var printerManager = PrinterManager.instance;
  var devices = <BluetoothPrinters>[];
  final macAddressFocusNode = FocusNode();
  BluetoothPrinters? _selectedDevice;
  bool _isLoading = false;
  int _loadingAtIndex = -1;
  StreamSubscription<PrinterDevice>? _subscription;
  var defaultPrinterType = PrinterType.bluetooth;
  var _isBle = false;
  late PrinterController printerController;

  @override
  void initState() {
    super.initState();
    FlutterBluePlus.systemDevices.then((item) {
      _connectedDevices=item;
    });
    _scanResultsSubscription = FlutterBluePlus.scanResults.listen((item) {
      _scanResults = item;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isorientation= MediaQuery.of(context).orientation == Orientation.landscape;
    printerController=Provider.of(context);
    Size size = MediaQuery.of(context).size;
    return ScaffoldMessenger(
      key: snackBarKeyB,
      child: Scaffold(
        appBar: customAooBare(context:context,title:LocaleKeys.search.tr(),onTap:(){
          Navigator.pop(context);
        },childAdd: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            InkWell(
              onTap: (){
                showModalBottomSheet(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                            top: Radius.circular(100.0))),
                    context: context,
                    isScrollControlled: true,
                    builder: (context) =>
                        StatefulBuilder(
                          builder: (BuildContext context,
                              void Function(void Function()) setState) {
                            return SingleChildScrollView(
                              child: addBluPrinter2(
                                  context, size, setState, isorientation),
                            );
                          },
                        ));
              },
              child: Row(
                children: [
                  ARText(title: LocaleKeys.add.tr(),
                    size: PSize.veryLarge,
                    mainAxisAlignment:MainAxisAlignment.start,
                    textAlign:TextAlign.start,
                    fontColor: AppColors.purpleColor,

                  ),
                  SizedBox(width: 5,),
                  Icon(Icons.add,size: 30,)
                ],
              ),
            )
          ],
        )
        ),
        body: RefreshIndicator(
          onRefresh: onRefresh,
          child: ListView(
            children: <Widget>[
              ..._buildScanResultTiles(context),
            ],
          ),
        ),
        floatingActionButton: buildScanButton(context),
      ),
    );

  }
  Widget buildScanButton(BuildContext context) {
    if (FlutterBluePlus.isScanningNow||_isLoading) {
      return FloatingActionButton(
        child: const Icon(Icons.stop),
        onPressed: onStopPressed,
        backgroundColor: Colors.red,
      );
    } else {
      return FloatingActionButton(child:
      ARText(title: LocaleKeys.search.tr(),
        size: PSize.medium,
        mainAxisAlignment:MainAxisAlignment.start,
        textAlign:TextAlign.start,
        fontColor: AppColors.white,

      ), backgroundColor:AppColors.purpleColor,onPressed: onScanPressed);
    }
  }
  Future onRefresh() async{
    if (_isLoading == false) {
      await onScanPressed1();
    }
    setState(() {});
    return Future.delayed(Duration(milliseconds: 500));
  }

  Future onStopPressed() async {
    try {
      if(_isLoading){
        _isLoading=false;
      }else{
      FlutterBluePlus.stopScan();
      }
    } catch (e) {
      print(e);
    }
    setState(() {});
  }
  Future onScanPressed() async {
    try {
      await onScanPressed1();
    } catch (e) {
      print(e);
    }
    setState(() {}); // force refresh of systemDevices
  }
  Future onScanPressed2() async {
    try {
      _scanResultsSubscription = FlutterBluePlus.scanResults.listen((results) {
        _scanResults = results;
        setState(() {});
      });
    } catch (e) {
      print(e);
    }
    setState(() {}); // force refresh of systemDevices
  }
  Future<void> onScanPressed1() async {
    devices.clear();
    _subscription = printerManager.discovery(type: defaultPrinterType, isBle: _isBle).listen((device) {
      devices.add(BluetoothPrinters(
        name: device.name,
        address: device.address,
        isBle: _isBle,
        vendorId: device.vendorId,
        productId: device.productId,
      ));
    });
    if(devices.isEmpty){
      try {
        await FlutterBluePlus.startScan(timeout: const Duration(seconds: 15));
        for(var device in _connectedDevices){
          devices.add(BluetoothPrinters(
            name: device.platformName,
            address: device.remoteId.toString(),
            isBle: _isBle,
            vendorId: device.platformName,
            productId: device.platformName,
          ));
        }
        for(var device in _scanResults){
          devices.add(BluetoothPrinters(
            name: device.advertisementData.localName,
            address: device.device.remoteId.toString(),
            isBle: _isBle,
            vendorId: device.device.platformName,
            productId: device.device.platformName,
          ));
        }
        } catch (e) {
        print(e);
      }
    }
    setState(() {});
  }

  List<Widget> _buildScanResultTiles(BuildContext context) {
    return devices
        .map(
          (r) => Row(
        children: <Widget>[
          Expanded(
            child: InkWell(
              onTap: ()async{
                print("dsak.fnldskfa");

                await printerController.setMacAddress(r);
                Navigator.pop(context);
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      r.name.toString(),
                      style: TextStyle(
                        color:
                        _selectedDevice?.name.toString() ==
                            r
                                .address
                            ? Colors.blue
                            : Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      r.address.toString(),
                      style: TextStyle(
                        color:
                        _selectedDevice?.address ==
                            r.address
                            ? Colors.blueGrey
                            : Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),


        ],
      ),
    )
        .toList();
  }

  addBluPrinter(context, size, setState, isorientation) {
    return Container(
        margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom),
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(
            vertical: size.height * 0.03, horizontal: size.width * 0.03),
        child: Column(children: [
          Text(
            "اضافة يدوية",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: "Almarai",
                color: Colors.grey.shade800,
                fontSize: isorientation?size.width * 0.02:size.width * 0.045,
                fontWeight: FontWeight.w500
            ),
          ),
          SizedBox(height: size.height * 0.01,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width:size.width * 0.24,
                child: Text(
                  LocaleKeys.name.tr(),
                  style: TextStyle(
                      fontFamily: "Almarai",
                      color: Colors.grey.shade800,
                      fontSize: isorientation?size.width * 0.015:size.width * 0.035,
                      fontWeight: FontWeight.w500
                  ),
                ),),
              Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  width: size.width * 0.7,
                  child: Container(
                    alignment: Alignment.center,
                    height: size.height * 0.07,
                    width: size.width * 0.7,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(44),
                    ),
                    child: TextField(
                      controller: printerName,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: "Almarai",
                        color: Colors.black,
                        fontSize: isorientation?size.width * 0.015: size.width * 0.04,
                      ),
                      decoration: InputDecoration(
                          isDense: true,
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: isorientation ? size.width * 0.04 : size
                                .width * 0.05,),
                          suffixIcon: IconButton(
                            alignment: Alignment.center,
                            onPressed: () {

                            },
                            icon: Icon(Icons.nest_cam_wired_stand_outlined,
                              color: Colors.blue,
                              size: isorientation ? size.width * 0.02 : size
                                  .width * 0.05,
                            ),
                          ),
                          hintStyle: TextStyle(
                            fontFamily: "Almarai",
                            color: Colors.grey.shade600,
                            fontSize: size.width * 0.035,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                width: 1,
                                color: Colors.grey
                            ),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                width: 1,
                                color: Colors.blue
                            ),
                            borderRadius: BorderRadius.circular(50),
                          )
                      ),
                    ),
                  )
              ),
            ],),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width:size.width * 0.24,
                child: Text(
                  LocaleKeys.mac_address_bluetooth_printer.tr(),
                  style: TextStyle(
                      fontFamily: "Almarai",
                      color: Colors.grey.shade800,
                      fontSize: isorientation?size.width * 0.015:size.width * 0.035,
                      fontWeight: FontWeight.w500
                  ),
                ),),
              Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  width: size.width * 0.7,
                  child: Container(
                    alignment: Alignment.center,
                    height: size.height * 0.07,
                    width: size.width * 0.7,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(44),
                    ),
                    child: TextField(
                      controller: printerMac,
                      textAlign: TextAlign.center,
                      onChanged: (value) {
                        setState(() {
                          formattedMacAddress = formatMacAddress(value);
                          print(formattedMacAddress);
                        });
                      },
                      style: TextStyle(
                        fontFamily: "Almarai",
                        color: Colors.black,
                        fontSize: isorientation?size.width * 0.015: size.width * 0.04,
                      ),
                      decoration: InputDecoration(
                          isDense: true,
                          hintText: 'الرجاءالكتابة بدون النقاط',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: isorientation ? size.width * 0.04 : size
                                .width * 0.05,),
                          suffixIcon: IconButton(
                            alignment: Alignment.center,
                            onPressed: () {
                            },
                            icon: Icon(Icons.nest_cam_wired_stand_outlined,
                              color: Colors.blue,
                              size: isorientation ? size.width * 0.02 : size
                                  .width * 0.05,
                            ),
                          ),
                          hintStyle: TextStyle(
                            fontFamily: "Almarai",
                            color: Colors.grey.shade600,
                            fontSize: size.width * 0.035,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                width: 1,
                                color: Colors.grey
                            ),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                width: 1,
                                color: Colors.blue
                            ),
                            borderRadius: BorderRadius.circular(50),
                          )
                      ),
                    ),
                  )
              ),
            ],),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(
                onTap: (){
                  if(printerName.text!=""&&formattedMacAddress!=""){
                    printerController.setMacAddress(BluetoothPrinters(name: printerName.text,address: formattedMacAddress));
                    Navigator.pop(context);
                  }
                },
                child: Container(
                  width: size.width/3,
                  padding: EdgeInsets.symmetric(vertical: 3),
                  decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20)
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    LocaleKeys.ok.tr(),
                    style: TextStyle(
                        fontFamily: "Almarai",
                        color: Colors.white,
                        fontSize: isorientation?size.width * 0.015:size.width * 0.035,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Container(
                  width: size.width/3,
                  padding: EdgeInsets.symmetric(vertical: 3),
                  decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20)
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    LocaleKeys.cancel.tr(),
                    style: TextStyle(
                        fontFamily: "Almarai",
                        color: Colors.white,
                        fontSize: isorientation?size.width * 0.015:size.width * 0.035,
                        fontWeight: FontWeight.w500
                    ),
                  ),
                ),
              )
            ],
          )
        ]));
  }
  addBluPrinter2(context, size, setState, isOrientation) {
    return Container(
        margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom),
        width: size.width,
        height: isOrientation?size.height*0.4:size.height*0.4,
        child:Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      )
                  ),
                  width: double.infinity,
                  child: ARText(title: "اضافة يدوية",
                    size: PSize.medium,
                    fontColor: AppColors.white,
                  ),
                )),
            Container(
                width:size.width,
              color: AppColors.white,
              padding: EdgeInsets.all(10),
              child: ARText(title: LocaleKeys.name.tr(),
                size: PSize.medium,
                mainAxisAlignment: MainAxisAlignment.start,
                fontColor: AppColors.purpleColor,
              )),
            Expanded(flex: 1,
                child: Container(
                  color: AppColors.white,
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                  alignment: Alignment.center,
                  child: ARTextField(
                      controller: printerName,
                      textInputType: TextInputType.number,
                      hintText: LocaleKeys.name.tr(),
                      contentPadding: EdgeInsets.zero,
                      textAlign: TextAlign.center,
                      enabledInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      focuseInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey),
                        borderRadius: BorderRadius.circular(20),
                      )                          ),)
            ),
            Container(
                width:size.width,
                color: AppColors.white,
                padding: EdgeInsets.all(10),
                child: ARText(title: LocaleKeys.mac_address_bluetooth_printer.tr(),
                  size: PSize.medium,
                  mainAxisAlignment: MainAxisAlignment.start,
                  fontColor: AppColors.purpleColor,
                )),
            Expanded(flex: 1,
                child: Container(
                  color: AppColors.white,
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                  alignment: Alignment.center,
                  child: ARTextField(
                      controller: printerMac,
                      textInputType: TextInputType.number,
                      hintText: 'الرجاءالكتابة بدون النقاط',
                      contentPadding: EdgeInsets.zero,
                      textAlign: TextAlign.center,
                      enabledInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      onChanged: (value) {
                        setState(() {
                          formattedMacAddress = formatMacAddress(value);
                          print(formattedMacAddress);
                        });
                      },
                      focuseInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey),
                        borderRadius: BorderRadius.circular(20),
                      )                          ),)
            ),
            Expanded(flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: isOrientation?BorderRadius.only(
                        bottomLeft: Radius.circular(25),
                        bottomRight: Radius.circular(25),
                      ):BorderRadius.circular(0)
                  ),
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () async {
                          if(printerName.text!=""&&formattedMacAddress!=""){
                            printerController.setMacAddress(BluetoothPrinters(name: printerName.text,address: formattedMacAddress));
                            Navigator.pop(context);
                          }
                        },
                        child: Container(
                          color: AppColors.purpleColor,
                          width: isOrientation?size.width/6:size.width/2.5,
                          alignment: Alignment.center,
                          child: ARText(title:LocaleKeys.add.tr(), size: PSize.medium,),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: isOrientation?size.width/6:size.width/2.5,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              border: Border.all(color: AppColors.purpleColor,width: 2)
                          ),
                          child: ARText(title:LocaleKeys.cancel.tr(), size: PSize.medium,fontColor: AppColors.purpleColor,),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ));
  }
  String formatMacAddress(String macAddress) {
    // Remove any non-alphanumeric characters
    macAddress = macAddress.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');

    // Insert ':' after every 2 characters
    final formatted = macAddress.replaceAllMapped(
      RegExp(r".{2}"),
          (match) => "${match.group(0)}:",
    );

    // Remove trailing ':' if present
    if (formatted.endsWith(':')) {
      return formatted.substring(0, formatted.length - 1);
    }
    return formatted;
  }
  String getNiceServiceData(Map<String, List<int>> data) {
    if (data.isEmpty) {
      return 'N/A';
    }
    return data.entries.map((v) => '${v.key}: ${getNiceHexArray(v.value)}').join(', ').toUpperCase();
  }
  String getNiceHexArray(List<int> bytes) {
    return '[${bytes.map((i) => i.toRadixString(16).padLeft(2, '0')).join(', ')}]';
  }
  String getNiceServiceUuids(List<String> serviceUuids) {
    return serviceUuids.isEmpty ? 'N/A' : serviceUuids.join(', ').toUpperCase();
  }

}
