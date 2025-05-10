import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/controller/printer_data_controller/printer_controller.dart';
import 'package:quroosh_menu/view/screen/settings_screen/printer_widget/printer_preferences.dart';
import '../../../../controller/invoice_print_controller/invoice_print_controller.dart';
import '../../../../model/database/database_model/drop_down_model.dart';
import 'printer_list.dart';

class addPrinterWidget extends StatefulWidget {
  const addPrinterWidget({Key? key}) : super(key: key);

  @override
  addPrinterW createState() => addPrinterW();
}

class addPrinterW extends State<addPrinterWidget> {
  addPrinterW({Key? key});

  @override
  void initState() {

    super.initState();
  }

  GlobalKey printerNameKey = GlobalKey();
  GlobalKey printerTypeKey = GlobalKey();
  GlobalKey printerMainKey = GlobalKey();
  GlobalKey printTypeKey = GlobalKey();
  GlobalKey printerSizeKey = GlobalKey();
  GlobalKey printerDataKey = GlobalKey();





  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    PrinterController printerController = Provider.of(context);
    AppDataController appDataController = Provider.of(context);
    InvoicePrintController invoicePrintController = Provider.of(context);
    bool isOrientation =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.symmetric(
                horizontal: size.width * 0.0, vertical: size.height * 0.01),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.purpleColor, width: 3),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      height: size.height / 16,
                      width: double.infinity,
                      color: AppColors.purpleColor,
                      padding:
                          EdgeInsets.symmetric(horizontal: size.width * 0.01),
                      child: Row(
                        children: [
                          Text(LocaleKeys.add_printer.tr(),
                              style: GoogleFonts.notoKufiArabic(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18)),
                        ],
                      )),
                  SizedBox(
                    height: size.height * 0.0,
                  ),
                  Form(
                    child: SingleChildScrollView(
                      child: Container(
                        height: isOrientation
                            ? size.height / 1.35
                            : size.height / 1.25,
                        color: Colors.white,
                        alignment: Alignment.topCenter,
                        margin: EdgeInsets.all(size.width * 0.01),
                        child: SingleChildScrollView(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: ARTitleWithList<DropDownModel>(
                                      title: LocaleKeys.printer_type.tr(),
                                      key: printerTypeKey,
                                      items: printerController.printerTypeList,
                                      width: isOrientation
                                          ? size.width * 0.35
                                          : size.width / 2.3,
                                      mandatory: true,
                                      compareFn: (item, sItem) =>
                                          item.name == sItem.name,
                                      selectedItem:
                                          printerController.printerTypeValue,
                                      itemAsString: (u) => "${u.name}",
                                      onChanged: (value) {
                                        printerController
                                            .setPrinterTypeValue(value!);
                                      },
                                      maxHeight: size.height * 0.3,
                                      dropdownValue: (context, unitsSelection) {
                                        return dropdownBuilderWidget(
                                            printerController
                                                    .printerTypeList.isNotEmpty
                                                ? unitsSelection!.name ?? ""
                                                : "",
                                            size);
                                      },
                                      itemBuilder: (BuildContext context, ca,
                                          bool isSelected) {
                                        return itemBuilderWidget(context, null,
                                            ca.name, null, isSelected);
                                      },
                                    )),
                                Expanded(
                                    key: printerDataKey,
                                    flex: 1,
                                    child: printerController.printerTypeValue.id == 2 ||
                                            printerController.printerTypeValue.id ==
                                                5 ||
                                            printerController.printerTypeValue.id ==
                                                6
                                        ? ARTitleWithField(
                                            title: LocaleKeys
                                                .mac_address_bluetooth_printer
                                                .tr(),
                                            controller: printerController
                                                .printerNameController,
                                            width: isOrientation
                                                ? size.width * 0.35
                                                : size.width / 2.3,
                                            child: InkWell(
                                                onTap: () {
                                                  final currentPath = GoRouter.of(context).routeInformationProvider.value.uri.path;
                                                  if(currentPath=='/MenuScreen/SettingScreen/PrinterScreen'){
                                                    context.go('/MenuScreen/SettingScreen/PrinterScreen/BluetoothPrinterSearch');
                                                  }else{
                                                    context.go('/MenuScreen/SettingScreen/BluetoothPrinterSearch');
                                                  }
                                                },
                                                child: Container(
                                                    width: isOrientation
                                                        ? size.width * 0.35
                                                        : size.width / 2.3,
                                                    alignment: Alignment.center,
                                                    padding: EdgeInsets.symmetric(
                                                        vertical: size.height *
                                                            0.015),
                                                    margin: EdgeInsets.symmetric(
                                                        vertical: size.height *
                                                            0.005),
                                                    decoration: BoxDecoration(
                                                      color: Theme.of(context)
                                                          .scaffoldBackgroundColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    child: ARText(
                                                      title: printerController
                                                                  .printerTypeValue
                                                                  .id ==
                                                              6
                                                          ? printerController
                                                                  .pdfDevicePrint
                                                                  .name ??
                                                              "+"
                                                          : printerController
                                                                  .bluetoothDevicePrint
                                                                  .address ??
                                                              "+",
                                                      size: PSize.veryLarge,
                                                      fontColor: Colors.black,
                                                    ))))
                                        : printerController.printerTypeValue.id == 4 ||
                                                printerController.printerTypeValue.id ==
                                                    3
                                            ? Container()
                                            : ARTitleWithField(
                                                title: LocaleKeys.printer_ip_address.tr(),
                                                controller: printerController.ipAddressController,
                                                width: isOrientation ? size.width * 0.35 : size.width / 2.3)),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: ARTitleWithField(
                                        title: LocaleKeys.name.tr(),
                                        key: printerNameKey,
                                        controller: printerController
                                            .printerNameController,
                                        width: isOrientation
                                            ? size.width * 0.35
                                            : size.width ,
                                        mandatory: true)),
                                isOrientation?Expanded(
                                    flex: 1,
                                    child: ARTitleWithField(
                                      title: LocaleKeys.printer_size.tr(),
                                      key: printerSizeKey,
                                      controller: printerController
                                          .printerNameController,
                                      width: isOrientation
                                          ? size.width * 0.7
                                          : size.width / 1.1,
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            children: [
                                              Checkbox(
                                                activeColor:
                                                AppColors.purpleColor,
                                                shape: CircleBorder(
                                                    eccentricity: 0.3),
                                                hoverColor:
                                                AppColors.purpleColor,
                                                focusColor:
                                                AppColors.purpleColor,
                                                materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                                checkColor:
                                                AppColors.purpleColor,
                                                splashRadius: 10,
                                                visualDensity:
                                                VisualDensity.standard,
                                                side: BorderSide(
                                                    color:
                                                    AppColors.purpleColor,
                                                    width: 2),
                                                fillColor:
                                                MaterialStateProperty.all(
                                                    Colors.white),
                                                overlayColor:
                                                MaterialStateProperty.all(
                                                    Colors.blue),
                                                value: printerController
                                                    .paperSize58,
                                                onChanged: (value) {
                                                  printerController
                                                      .setPaperSize(false);
                                                  printerController
                                                      .setPaperSizes(19.0);
                                                },
                                              ),
                                              ARText(
                                                title: "58",
                                                size: PSize.small,
                                                fontColor: AppColors.black,
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            children: [
                                              Checkbox(
                                                activeColor:
                                                AppColors.purpleColor,
                                                shape: CircleBorder(
                                                    eccentricity: 0.3),
                                                hoverColor:
                                                AppColors.purpleColor,
                                                focusColor:
                                                AppColors.purpleColor,
                                                materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                                checkColor:
                                                AppColors.purpleColor,
                                                splashRadius: 10,
                                                visualDensity:
                                                VisualDensity.standard,
                                                side: BorderSide(
                                                    color:
                                                    AppColors.purpleColor,
                                                    width: 2),
                                                fillColor:
                                                MaterialStateProperty.all(
                                                    Colors.white),
                                                overlayColor:
                                                MaterialStateProperty.all(
                                                    Colors.blue),
                                                value: printerController
                                                    .paperSize80,
                                                onChanged: (value) {
                                                  printerController
                                                      .setPaperSize(true);
                                                  printerController
                                                      .setPaperSizes(42.0);
                                                },
                                              ),
                                              ARText(
                                                title: "80",
                                                size: PSize.small,
                                                fontColor: AppColors.black,
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Container(
                                              width: isOrientation
                                                  ? size.width / 10
                                                  : size.width / 5,
                                              margin: EdgeInsets.symmetric(
                                                  vertical: size.height * 0.0),
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: Theme.of(context)
                                                        .primaryColor),
                                                color: Theme.of(context)
                                                    .scaffoldBackgroundColor,
                                                borderRadius:
                                                BorderRadius.circular(10),
                                              ),
                                              child: ARTextField(
                                                onTap: () {},
                                                controller: printerController
                                                    .paperSizeController,
                                                hintText: printerController
                                                    .paperSize
                                                    .toString(),
                                                onChanged: (value) {
                                                  bool a = true;
                                                  try {
                                                    double.parse(value);
                                                  } on FormatException {
                                                    a = false;
                                                    ToastWidget.getToastModel(
                                                        LocaleKeys
                                                            .Negative_characters_not_allowed
                                                            .tr(),
                                                        context);
                                                  } finally {
                                                    if (a) {
                                                      printerController
                                                          .setPaperSizes(
                                                          double.parse(
                                                              value));
                                                    }
                                                  }
                                                },
                                                hintStyle: isOrientation
                                                    ? Theme.of(context)
                                                    .textTheme
                                                    .titleSmall!
                                                    .copyWith(
                                                    color:
                                                    AppColors.grey)
                                                    : Theme.of(context)
                                                    .textTheme
                                                    .titleMedium!
                                                    .copyWith(
                                                    color:
                                                    AppColors.grey),
                                                style: isOrientation
                                                    ? Theme.of(context)
                                                    .textTheme
                                                    .titleSmall!
                                                    .copyWith(
                                                    color:
                                                    AppColors.grey)
                                                    : Theme.of(context)
                                                    .textTheme
                                                    .titleMedium!
                                                    .copyWith(
                                                    color:
                                                    AppColors.grey),
                                                textAlign: TextAlign.center,
                                                enabledInputBorder:
                                                OutlineInputBorder(
                                                  borderSide: BorderSide.none,
                                                  borderRadius:
                                                  BorderRadius.circular(0),
                                                ),
                                                focuseInputBorder:
                                                OutlineInputBorder(
                                                  borderSide: BorderSide.none,
                                                  borderRadius:
                                                  BorderRadius.circular(0),
                                                ),
                                                contentPadding:
                                                EdgeInsets.symmetric(
                                                    vertical: 0,
                                                    horizontal: 5),
                                              )),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          InkWell(
                                              onTap: () {
                                                final currentPath = GoRouter.of(context).routeInformationProvider.value.uri.path;
                                                if (printerController
                                                    .printerTypeValue.id ==
                                                    1) {
                                                  if (printerController
                                                      .ipAddressController
                                                      .text != "") {
                                                    if(currentPath=='/MenuScreen/SettingScreen/PrinterScreen'){
                                                      context.go('/MenuScreen/SettingScreen/PrinterScreen/PrintTestScreen');
                                                    }else{
                                                      context.go('/MenuScreen/SettingScreen/PrintTestScreen');
                                                    }
                                                  } else {
                                                    ToastWidget.getToastModel(
                                                        LocaleKeys
                                                            .enter_printer_ip
                                                            .tr(),
                                                        context);
                                                  }
                                                } else if (printerController
                                                    .printerTypeValue.id ==
                                                    2) {
                                                  if (printerController
                                                      .bluetoothDevicePrint
                                                      .address ==
                                                      null) {
                                                    ToastWidget.getToastModel(
                                                        LocaleKeys
                                                            .mac_address_bluetooth_printer
                                                            .tr(),
                                                        context);
                                                  } else {
                                                    if(currentPath=='/MenuScreen/SettingScreen/PrinterScreen'){
                                                      context.go('/MenuScreen/SettingScreen/PrinterScreen/PrintTestScreen');
                                                    }else{
                                                      context.go('/MenuScreen/SettingScreen/PrintTestScreen');
                                                    }
                                                  }
                                                } else if (printerController
                                                    .printerTypeValue.id ==
                                                    3) {
                                                  ToastWidget.getToastModel(
                                                      LocaleKeys
                                                          .mac_address_bluetooth_printer
                                                          .tr(),
                                                      context);
                                                } else {
                                                  if(currentPath=='/MenuScreen/SettingScreen/PrinterScreen'){
                                                    context.go('/MenuScreen/SettingScreen/PrinterScreen/PrintTestScreen');
                                                  }else{
                                                    context.go('/MenuScreen/SettingScreen/PrintTestScreen');
                                                  }
                                                }
                                              },
                                              child: Container(
                                                margin: EdgeInsets.symmetric(
                                                    horizontal:
                                                    size.width * 0.01,
                                                    vertical:
                                                    size.height * 0.0),
                                                padding: EdgeInsets.symmetric(
                                                    horizontal:
                                                    size.width * 0.01,
                                                    vertical:
                                                    size.height * 0.01),
                                                height: size.height * 0.06,
                                                width: isOrientation
                                                    ? size.width / 10
                                                    : size.width / 5,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                    color: Theme.of(context)
                                                        .primaryColor,
                                                    border: Border.all(
                                                        color: Theme.of(context)
                                                            .primaryColor),
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                        10)),
                                                child: ARText(
                                                  title: LocaleKeys.test.tr(),
                                                  size: PSize.small,
                                                  fontColor: Theme.of(context)
                                                      .cardColor,
                                                ),
                                              )),
                                        ],
                                      ),
                                    )):Container(),
                              ],
                            ),
                            Row(
                              children: [
                                !isOrientation?Expanded(
                                    flex: 1,
                                    child: ARTitleWithField(
                                      title: LocaleKeys.printer_size.tr(),
                                      key: printerSizeKey,
                                      controller: printerController
                                          .printerNameController,
                                      width: isOrientation
                                          ? size.width * 0.7
                                          : size.width / 1.1,
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            children: [
                                              Checkbox(
                                                activeColor:
                                                AppColors.purpleColor,
                                                shape: CircleBorder(
                                                    eccentricity: 0.3),
                                                hoverColor:
                                                AppColors.purpleColor,
                                                focusColor:
                                                AppColors.purpleColor,
                                                materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                                checkColor:
                                                AppColors.purpleColor,
                                                splashRadius: 10,
                                                visualDensity:
                                                VisualDensity.standard,
                                                side: BorderSide(
                                                    color:
                                                    AppColors.purpleColor,
                                                    width: 2),
                                                fillColor:
                                                MaterialStateProperty.all(
                                                    Colors.white),
                                                overlayColor:
                                                MaterialStateProperty.all(
                                                    Colors.blue),
                                                value: printerController
                                                    .paperSize58,
                                                onChanged: (value) {
                                                  printerController
                                                      .setPaperSize(false);
                                                  printerController
                                                      .setPaperSizes(19.0);
                                                },
                                              ),
                                              ARText(
                                                title: "58",
                                                size: PSize.small,
                                                fontColor: AppColors.black,
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            children: [
                                              Checkbox(
                                                activeColor:
                                                AppColors.purpleColor,
                                                shape: CircleBorder(
                                                    eccentricity: 0.3),
                                                hoverColor:
                                                AppColors.purpleColor,
                                                focusColor:
                                                AppColors.purpleColor,
                                                materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                                checkColor:
                                                AppColors.purpleColor,
                                                splashRadius: 10,
                                                visualDensity:
                                                VisualDensity.standard,
                                                side: BorderSide(
                                                    color:
                                                    AppColors.purpleColor,
                                                    width: 2),
                                                fillColor:
                                                MaterialStateProperty.all(
                                                    Colors.white),
                                                overlayColor:
                                                MaterialStateProperty.all(
                                                    Colors.blue),
                                                value: printerController
                                                    .paperSize80,
                                                onChanged: (value) {
                                                  printerController
                                                      .setPaperSize(true);
                                                  printerController
                                                      .setPaperSizes(42.0);
                                                },
                                              ),
                                              ARText(
                                                title: "80",
                                                size: PSize.small,
                                                fontColor: AppColors.black,
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Container(
                                              width: isOrientation
                                                  ? size.width / 10
                                                  : size.width / 5,
                                              margin: EdgeInsets.symmetric(
                                                  vertical: size.height * 0.0),
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: Theme.of(context)
                                                        .primaryColor),
                                                color: Theme.of(context)
                                                    .scaffoldBackgroundColor,
                                                borderRadius:
                                                BorderRadius.circular(10),
                                              ),
                                              child: ARTextField(
                                                onTap: () {},
                                                controller: printerController
                                                    .paperSizeController,
                                                hintText: printerController
                                                    .paperSize
                                                    .toString(),
                                                onChanged: (value) {
                                                  bool a = true;
                                                  try {
                                                    double.parse(value);
                                                  } on FormatException {
                                                    a = false;
                                                    ToastWidget.getToastModel(
                                                        LocaleKeys
                                                            .Negative_characters_not_allowed
                                                            .tr(),
                                                        context);
                                                  } finally {
                                                    if (a) {
                                                      printerController
                                                          .setPaperSizes(
                                                          double.parse(
                                                              value));
                                                    }
                                                  }
                                                },
                                                hintStyle: isOrientation
                                                    ? Theme.of(context)
                                                    .textTheme
                                                    .titleSmall!
                                                    .copyWith(
                                                    color:
                                                    AppColors.grey)
                                                    : Theme.of(context)
                                                    .textTheme
                                                    .titleMedium!
                                                    .copyWith(
                                                    color:
                                                    AppColors.grey),
                                                style: isOrientation
                                                    ? Theme.of(context)
                                                    .textTheme
                                                    .titleSmall!
                                                    .copyWith(
                                                    color:
                                                    AppColors.grey)
                                                    : Theme.of(context)
                                                    .textTheme
                                                    .titleMedium!
                                                    .copyWith(
                                                    color:
                                                    AppColors.grey),
                                                textAlign: TextAlign.center,
                                                enabledInputBorder:
                                                OutlineInputBorder(
                                                  borderSide: BorderSide.none,
                                                  borderRadius:
                                                  BorderRadius.circular(0),
                                                ),
                                                focuseInputBorder:
                                                OutlineInputBorder(
                                                  borderSide: BorderSide.none,
                                                  borderRadius:
                                                  BorderRadius.circular(0),
                                                ),
                                                contentPadding:
                                                EdgeInsets.symmetric(
                                                    vertical: 0,
                                                    horizontal: 5),
                                              )),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          InkWell(
                                              onTap: () {
                                                final currentPath = GoRouter.of(context).routeInformationProvider.value.uri.path;
                                                if (printerController
                                                    .printerTypeValue.id ==
                                                    1) {
                                                  if (printerController
                                                      .ipAddressController
                                                      .text != "") {
                                                    if(currentPath=='/MenuScreen/SettingScreen/PrinterScreen'){
                                                      context.go('/MenuScreen/SettingScreen/PrinterScreen/PrintTestScreen');
                                                    }else{
                                                      context.go('/MenuScreen/SettingScreen/PrintTestScreen');
                                                    }
                                                  } else {
                                                    ToastWidget.getToastModel(
                                                        LocaleKeys
                                                            .enter_printer_ip
                                                            .tr(),
                                                        context);
                                                  }
                                                } else if (printerController
                                                    .printerTypeValue.id ==
                                                    2) {
                                                  if (printerController
                                                      .bluetoothDevicePrint
                                                      .address ==
                                                      null) {
                                                    ToastWidget.getToastModel(
                                                        LocaleKeys
                                                            .mac_address_bluetooth_printer
                                                            .tr(),
                                                        context);
                                                  } else {
                                                    if(currentPath=='/MenuScreen/SettingScreen/PrinterScreen'){
                                                      context.go('/MenuScreen/SettingScreen/PrinterScreen/PrintTestScreen');
                                                    }else{
                                                      context.go('/MenuScreen/SettingScreen/PrintTestScreen');
                                                    }
                                                  }
                                                } else if (printerController
                                                    .printerTypeValue.id ==
                                                    3) {
                                                  ToastWidget.getToastModel(
                                                      LocaleKeys
                                                          .mac_address_bluetooth_printer
                                                          .tr(),
                                                      context);
                                                } else {
                                                  if(currentPath=='/MenuScreen/SettingScreen/PrinterScreen'){
                                                    context.go('/MenuScreen/SettingScreen/PrinterScreen/PrintTestScreen');
                                                  }else{
                                                    context.go('/MenuScreen/SettingScreen/PrintTestScreen');
                                                  }
                                                }
                                              },
                                              child: Container(
                                                margin: EdgeInsets.symmetric(
                                                    horizontal:
                                                    size.width * 0.01,
                                                    vertical:
                                                    size.height * 0.0),
                                                padding: EdgeInsets.symmetric(
                                                    horizontal:
                                                    size.width * 0.01,
                                                    vertical:
                                                    size.height * 0.01),
                                                height: size.height * 0.06,
                                                width: isOrientation
                                                    ? size.width / 10
                                                    : size.width / 5,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                    color: Theme.of(context)
                                                        .primaryColor,
                                                    border: Border.all(
                                                        color: Theme.of(context)
                                                            .primaryColor),
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                        10)),
                                                child: ARText(
                                                  title: LocaleKeys.test.tr(),
                                                  size: PSize.small,
                                                  fontColor: Theme.of(context)
                                                      .cardColor,
                                                ),
                                              )),
                                        ],
                                      ),
                                    )):Container(),
                              ],
                            ),
                            Column(
                                    children: [
                                      Row(
                                        children: [
                                          ARTitleWithField(
                                              title: LocaleKeys
                                                  .Sub_printer_title.tr(),
                                              controller: printerController
                                                  .namePrintingStreamController,
                                              width: isOrientation
                                                  ? size.width * 0.35
                                                  : size.width / 2.3),
                                          ARTitleWithList<DropDownModel>(
                                            title: LocaleKeys.All_groups.tr(),
                                            items:
                                                printerController.allGroupsList,
                                            width: isOrientation
                                                ? size.width * 0.35
                                                : size.width / 2.3,
                                            mandatory: true,
                                            compareFn: (item, sItem) =>
                                                item.name == sItem.name,
                                            selectedItem: printerController
                                                .allGroupsValue,
                                            itemAsString: (u) => "${u.name}",
                                            onChanged: (value) {
                                              printerController
                                                  .setAllGroups(value!);
                                            },
                                            maxHeight: size.height * 0.3,
                                            dropdownValue:
                                                (context, unitsSelection) {
                                              return dropdownBuilderWidget(
                                                  printerController
                                                          .allGroupsList
                                                          .isNotEmpty
                                                      ? unitsSelection!.name ??
                                                          ""
                                                      : "",
                                                  size);
                                            },
                                            itemBuilder: (BuildContext context,
                                                ca, bool isSelected) {
                                              return itemBuilderWidget(
                                                  context,
                                                  null,
                                                  ca.name,
                                                  null,
                                                  isSelected);
                                            },
                                          ),
                                        ],
                                      ),
                                      ARTitleWithField(
                                          title: LocaleKeys
                                              .The_number_repetitions.tr(),
                                          controller: printerController
                                              .printingCountController,
                                          width: isOrientation
                                              ? size.width * 0.35
                                              : size.width / 1.1),
                                    ],
                                  ),

                                    printerController.allGroupsValue.id == 0
                                ? Column(
                                    children: [
                                      Row(
                                        children: [
                                          ARTitleWithField(
                                              title: LocaleKeys.add_product
                                                  .tr(),
                                              controller: printerController
                                                  .printerNameController,
                                              width: isOrientation
                                                  ? size.width * 0.35
                                                  : size.width / 2.3,
                                              child: InkWell(
                                                  onTap: () {
                                                    printerController
                                                        .getProducts(1);
                                                    printerController
                                                        .setPrintingStream(
                                                            printerController
                                                                .printingStream,
                                                            forAll: false);
                                                    printerController
                                                        .getProductsAdded();
                                                    printerController
                                                        .handleNext();
                                                    addPrinterPreferencesProduct(
                                                        context);
                                                  },
                                                  child: Container(
                                                      width: isOrientation
                                                          ? size.width * 0.35
                                                          : size.width / 2.3,
                                                      alignment: Alignment
                                                          .center,
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              vertical:
                                                                  size.height *
                                                                      0.015),
                                                      margin:
                                                          EdgeInsets.symmetric(
                                                              vertical:
                                                                  size.height *
                                                                      0.005),
                                                      decoration: BoxDecoration(
                                                        color: Theme.of(context)
                                                            .scaffoldBackgroundColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: ARText(
                                                        title: printerController
                                                                .productsAddedList
                                                                .isNotEmpty
                                                            ? "${printerController.productsAddedList.length}"
                                                            : "+",
                                                        size: PSize.veryLarge,
                                                        fontColor: Colors.black,
                                                      )))),
                                          ARTitleWithField(
                                              title:
                                                  "${LocaleKeys.add.tr()} ${LocaleKeys.categories.tr()}",
                                              controller: printerController
                                                  .printerNameController,
                                              width: isOrientation
                                                  ? size.width * 0.35
                                                  : size.width / 2.3,
                                              child: InkWell(
                                                  onTap: () {
                                                    printerController.getCategories();
                                                    printerController
                                                        .setPrintingStream(
                                                            printerController
                                                                .printingStream,
                                                            forAll: false);
                                                    printerController
                                                        .getCategoriesAdded();
                                                    addPrinterPreferencesCategories(
                                                        context);
                                                  },
                                                  child: Container(
                                                      width: isOrientation
                                                          ? size.width * 0.35
                                                          : size.width / 2.3,
                                                      alignment: Alignment
                                                          .center,
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              vertical:
                                                                  size.height *
                                                                      0.015),
                                                      margin:
                                                          EdgeInsets.symmetric(
                                                              vertical:
                                                                  size.height *
                                                                      0.005),
                                                      decoration: BoxDecoration(
                                                        color: Theme.of(context)
                                                            .scaffoldBackgroundColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: ARText(
                                                        title: printerController
                                                                .categoriesAddedList
                                                                .isNotEmpty
                                                            ? "${printerController.categoriesAddedList.length}"
                                                            : "+",
                                                        size: PSize.veryLarge,
                                                        fontColor: Colors.black,
                                                      ))))
                                        ],
                                      ),
                                    ],
                                  )
                                : Container(),
                            SizedBox(
                              height:
                                      printerController.allGroupsValue.id == 0
                                  ? 0
                                  :
                                       size.height * 0.02
                                      ,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                InkWell(
                                  onTap: () async {
                                    if(printerController.printerNameController.text!=""){
                                    await printerController.addNewPrinter();
                                    appDataController.setPrinterChild(PrinterListDefinitions());
                                    printerController.restAddPrinter();
                                    printerController.restPrintingStream();
                                    printerController.getAllPrinter();
                                    invoicePrintController.getPrinters();
                                  }else{
                                    ToastWidget.getToastModel(LocaleKeys.empty_fields.tr, context);
                                    }
                                    },
                                  child: Container(
                                    color: AppColors.purpleColor,
                                    width: isOrientation
                                        ? size.width / 5
                                        : size.width / 3,
                                    alignment: Alignment.center,
                                    padding: EdgeInsets.symmetric(
                                        vertical: size.height * 0.02),
                                    child: ARText(
                                      title: LocaleKeys.add.tr(),
                                      size: PSize.medium,
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () async {
                                    appDataController.setPrinterChild(PrinterListDefinitions());
                                    printerController.restAddPrinter();
                                    printerController.restPrintingStream();
                                    printerController.restProductsAddedList();
                                    printerController.restCategoriesAddedList();
                                  },
                                  child: Container(
                                    width: isOrientation
                                        ? size.width / 5
                                        : size.width / 3,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AppColors.purpleColor,
                                            width: 2)),
                                    padding: EdgeInsets.symmetric(
                                        vertical: size.height * 0.02),
                                    child: ARText(
                                      title: LocaleKeys.cancel.tr(),
                                      size: PSize.medium,
                                      fontColor: AppColors.purpleColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )),
                      ),
                    ),
                  )
                ],
              ),
            ))
      ],
    );
  }
}
