import 'dart:io';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'custom_texts.dart';



class ToastWidget{

  static getToastModel(title,context)async{
    if(Platform.isWindows ){
      return  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: AppColors.purpleColor2,
        elevation: 16.0,
        behavior: SnackBarBehavior.floating,
        content: ARText(title: title,size: PSize.medium,),
      ));
    }else {
      return  Fluttertoast.showToast(
        msg: title,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 01,
        backgroundColor:AppColors.purpleColor,
        textColor: Colors.white,
      );
    }
  }
  static getToast(title)async{
    if(Platform.isWindows ){
      print(title);
    }else {
      return  Fluttertoast.showToast(
        msg: title,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 01,
        backgroundColor:AppColors.purpleColor,
        textColor: Colors.white,
      );
    }
  }

}