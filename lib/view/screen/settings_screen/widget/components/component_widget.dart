

import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget titleWidget(title,{Color? color }) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
    child: ARText(title: title,
      size: PSize.medium,
      fontColor: color ?? AppColors.black,
    ),);
}
Widget switchWidget(title,bool value,onChanged, {Color? color,Widget? child }) {
  return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color??AppColors.white,
        boxShadow: [
          BoxShadow(
            color: color!=null?Colors.white.withOpacity(0.1):Colors.black.withOpacity(0.1),
            blurRadius: 1,
            spreadRadius: 1,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ARText(title: title,
            size: PSize.small,
            fontColor: AppColors.black,
          ),
          child??CupertinoSwitch(
            value: value,
            onChanged: onChanged,
            trackColor: Colors.grey.shade300,
            activeColor: AppColors.purpleColor2,
          ),
        ],));
}
Widget rowSettingWidget(title,title2,onTap, {Color? color,bool both=false,bool permissions=false,bool permissionsValue=false  }) {
  return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 1,
            spreadRadius: 1,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      padding:  EdgeInsets.symmetric(vertical: title2!=null&&both?10:title2!=null?15:10, horizontal: 10),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child:InkWell(
          onTap: onTap,
          child:Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ARText(title: title,
                size: PSize.small,
                fontColor: color ?? AppColors.black,
              ),
              title2!=null&&both?Row(
                children: [
                  ARText(title: title2,
                    size: PSize.small,
                    fontColor: color ?? AppColors.grey,
                  ),Icon(Icons.arrow_forward_ios_outlined)
                ],
              ):title2!=null?permissions?Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: permissionsValue?AppColors.greenColor:
                    AppColors.red,
                    borderRadius: BorderRadius.circular(10)
                ),
                child: ARText(title: title2,
                  size: PSize.small,
                  fontColor: color ?? AppColors.white,
                ),
              ):ARText(title: title2,
                size: PSize.small,
                fontColor: color ?? AppColors.grey,
              ):Icon(Icons.arrow_forward_ios_outlined),
            ],)));
}
Widget rowSettingWidget2(title,title2, {Color? color,bool both=false,bool three=false,bool permissions=false,
  bool permissionsValue=false,bool permissionsValue2=false,title3  }) {
  return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.white,
      ),
      padding:  EdgeInsets.symmetric(vertical: title2!=null&&both?10:title2!=null?15:10, horizontal: 10),
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
      child:InkWell(
          child:Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: ARText(title: title,
                size: PSize.small,maxLines: 2,
                mainAxisAlignment: MainAxisAlignment.start,
                fontColor: color ?? AppColors.black,
              )),
              title2!=null&&both?Row(
                children: [
                  ARText(title: title2,
                    size: PSize.small,
                    fontColor: color ?? AppColors.grey,
                  ),Icon(Icons.arrow_forward_ios_outlined)
                ],
              ):Row(
                children: [
                  title2!=null?permissions?Container(
              padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: permissionsValue?AppColors.greenColor:
            AppColors.red,
            borderRadius: BorderRadius.circular(10)
        ),
        child: ARText(title: title2,
          size: PSize.small,
          fontColor: color ?? AppColors.white,
        ),
      ):ARText(title: title2,
    size: PSize.small,
    fontColor: color ?? AppColors.grey,
  ):Icon(Icons.arrow_forward_ios_outlined),
                  three?SizedBox(width: 4,):Container(),
                  three?Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: permissionsValue2?AppColors.greenColor:
                        AppColors.red,
                        borderRadius: BorderRadius.circular(10)
                    ),
                    child: ARText(title: title3!,
                      size: PSize.small,
                      fontColor: color ?? AppColors.white,
                    ),
                  ):Container()
                ],
              ),

            ],)));
}
Widget mainRowSetting(title,icon,onTap, {Color? color,bool both=false }) {
  return InkWell(
      onTap: onTap,
      child:Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 1,
            spreadRadius: 1,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      padding:  EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child:Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon),
              ARText(title: title,
                size: PSize.medium,
                fontColor: color ?? AppColors.black,
              ),
              Icon(Icons.arrow_forward_ios_outlined),
            ],)));
}

Widget checkboxWidget(title,title1,bool value1,onChanged1,title2,bool value2,onChanged2, {Color? color }) {
  return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 1,
            spreadRadius: 1,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child:Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children: [
          ARText(title: title,
            size: PSize.small,
            fontColor: color ?? AppColors.black,
          ),
          Row(
            children: [
              Expanded(flex: 1,child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ARText(title: title1,
                    size: PSize.small,
                    fontColor: color ?? AppColors.black,
                  ),
                  Checkbox(
                      activeColor: Colors.white,
                      shape: CircleBorder(),
                      hoverColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      materialTapTargetSize: MaterialTapTargetSize.padded,
                      checkColor:  Colors.blue,
                      splashRadius: 10,
                      visualDensity: VisualDensity.adaptivePlatformDensity,
                      side: BorderSide(color: Colors.blue,),
                      fillColor:MaterialStateProperty.all(Colors.white),
                      value: value1,
                      onChanged: onChanged1
                  ),

                ],)),
               Expanded(flex: 1,child:Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ARText(title: title2,
                    size: PSize.small,
                    fontColor: color ?? AppColors.black,
                  ),
                  Checkbox(
                      activeColor: Colors.white,
                      shape: CircleBorder(),
                      hoverColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      materialTapTargetSize: MaterialTapTargetSize.padded,
                      checkColor:  Colors.blue,
                      splashRadius: 10,
                      visualDensity: VisualDensity.adaptivePlatformDensity,
                      side: BorderSide(color: Colors.blue,),
                      fillColor:MaterialStateProperty.all(Colors.white),
                      value: value2,
                      onChanged: onChanged2                  ),

                ],)),
            ],
          )
        ],
      ));
}
