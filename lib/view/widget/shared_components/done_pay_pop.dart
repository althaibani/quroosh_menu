import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/root/root_management.dart';





class DoneDialogPop  extends StatelessWidget {
  final int type;
  DoneDialogPop({Key? key, this.type=1}) : super(key: key);
  late bool isOrientation;
  late Size size ;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return Container(
      width: size.width * 0.45,
      height:  size.height * 0.4,
      alignment: Alignment.center,
      decoration:BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(29)
      ),
      child:
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                ),
            child:  Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: type==1?AppColors.greenColor:AppColors.red,
                  border: Border.all(width: 7, color: type==1? Color(0xFFBCEBBD):
                  Color(0xFFEBBCC0))),
              child:  Icon(
                type==1?Icons.done:Icons.close,
                color: Colors.white,
                size: size.height * 0.12,
              ),
            ),
          ),
          Expanded(child: Container(
            decoration:BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(29)
            ),
            child: Column(
              children: [
                ARText(title:type==1?"تم":"خطاء", size: PSize.large,fontColor: AppColors.blackPrint,),
                ARText(title:type==1?"تم ارسال الطلب":"تم تنفيذ الطلب ولكن لم يتم إرساله للكاشير. يرجى التأكد من الاتصال بالسيرفر.",
                  size: PSize.medium,fontColor: AppColors.blackPrint,maxLines: 10,),
                InkWell(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: size.width*0.2,
                    padding: EdgeInsets.symmetric(vertical: 10),
                    margin: EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                        color: type==1?AppColors.greenColor:AppColors.red,
                        ),
                    child: ARText(title:LocaleKeys.ok.tr(),
                      size: PSize.medium,fontColor: AppColors.white,),
                  ),
                )
              ],
            ),
          ))
        ],
      )
      ,);
  }
}
doneDialogPop({int type=1}) async{
  await Future.delayed(Duration(milliseconds: 100));
  print("object deon0");
  BuildContext? context=rootNavigatorKey.currentContext;
  return showAnimatedDialog(
    context: context!,
    barrierDismissible: true,
    barrierColor: Colors.transparent,
    builder: (BuildContext context) {
      return Dialog(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child:DoneDialogPop(type:type));
    },
    animationType: DialogTransitionType.rotate3D,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}