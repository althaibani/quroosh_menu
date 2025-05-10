import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:clipboard/clipboard.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class DialogDeviceInformation extends StatelessWidget {



  late AppDataController appDataController;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    appDataController = Provider.of(context);
    return SizedBox(
      height: isOrientation?size.height*0.55:size.height*0.55,
      width: isOrientation?size.width*0.45:size.width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
                width: isOrientation?size.width*0.45:size.width,
                child: ARText(title:LocaleKeys.Device_information.tr(),
                  size: PSize.medium,
                  fontColor: AppColors.white,
                ),
              )),
          Expanded(flex: 5,
              child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(25),
                        bottomLeft: Radius.circular(25),
                      )
                  ),
                  width: isOrientation?size.width*0.45:size.width,
                  child:Column(
                    children: [
                      informationRow("","",all: true),
                      informationRow(appDataController.appData.siteName??"","الشركة"),
                      informationRow(appDataController.appData.warehousesName??"","المخزن"),
                      informationRow(appDataController.appData.warehouseId??"","رقم المخزن"),
                      informationRow(appDataController.appData.userName??"","اسم المستخدم"),
                      informationRow(appDataController.appData.firstName??"","البائع المرتبط بالمستخدم"),
                      informationRow(appDataController.appData.apiKey??"","api-key"),
                      informationRow(appDataController.appData.warehouseCode??"","warehouse-code"),
                    ],
                  ))),

        ],
      ),
    );
  }
  informationRow(title2,title,{bool all=false}){
    return Expanded(flex:1,child: Row(
      children: [
        Expanded(flex:2,child:  ARText(title:title,
          size: PSize.medium,
          fontColor: AppColors.black,
        ),),
        Expanded(flex:5,child:  ARText(title:title2,
          size: PSize.medium,
          fontColor: AppColors.black,
        ),),
        Expanded(flex:1,child: InkWell(
          onTap: (){
            if(all){
              var allText="الشركة: ${appDataController.appData.siteName??""}\n"
                  "المخزن: ${appDataController.appData.warehousesName??""}\n"
                  "رقم المخزن: ${appDataController.appData.warehouseId??""}\n"
                  "اسم المستخدم: ${appDataController.appData.userName??""}\n"
                  "البائع المرتبط بالمستخدم: ${appDataController.appData.firstName??""}\n"
                  "api-key: ${appDataController.appData.apiKey??""}\n"
                  "warehouse-code: ${appDataController.appData.warehouseCode??""}\n";
              if(allText.trim() == ""){
                print('enter text');
              } else {
                print(allText);
                FlutterClipboard.copy(allText).then(( value ) => print('copied $allText'));
              }
            }else{
            if(title2.trim() == ""){
              print('enter text');
            } else {
              print(title2);
              FlutterClipboard.copy(title2).then(( value ) =>
                  print('copied $title2'));
            }}
          },
          child:  Container(
            padding: EdgeInsets.symmetric(vertical: 10),
            margin: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400)
            ),
            child: ARText(title: all?"نسخ الكل":"نسخ",size: PSize.small,fontColor: AppColors.black,),
          ),),
        ),
      ],
    ));
  }
}
dialogDeviceInformation(BuildContext context) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogDeviceInformation());},
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: Duration(milliseconds: 500),
  ):showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
              top: Radius.circular(100.0))),
      context: context,
      isScrollControlled: true,
      builder: (context) =>
          SingleChildScrollView(
            child: DialogDeviceInformation(),
          )
  );
}