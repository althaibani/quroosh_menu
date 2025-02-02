import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'custom_texts.dart';




Widget  customButton(title, index,size, onTap,indexColors) {
  return Expanded(flex:1,child: InkWell(onTap: onTap, child: Container(
    decoration: BoxDecoration(
      color: index==indexColors?AppColors.purpleColor:AppColors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: AppColors.white,width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 5,
          spreadRadius: 1,
          offset: const Offset(0, 0),
        ),
      ],
    ),
    padding: EdgeInsets.symmetric(horizontal: 5),
    margin: EdgeInsets.symmetric(horizontal: 5),
    alignment: Alignment.center,
    child: ARText(title: title, size: PSize.medium,mainAxisAlignment: MainAxisAlignment.center,textAlign: TextAlign.center,fontColor:index==indexColors?AppColors.white:AppColors.purpleColor),
  )));
}