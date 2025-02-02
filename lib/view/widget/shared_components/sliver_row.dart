import 'package:flutter/material.dart';

import '../../../style/app_style.dart';
import 'custom_button.dart';
import 'custom_texts.dart';
import 'image_widget.dart';

Widget sliverRow(title,image,onTap,{bool printType=false,bool openPrinter=false}){
  return InkWell(
    onTap: onTap,
    child: Container(
        padding: EdgeInsets.symmetric(vertical:  15, horizontal: 5),
        margin: EdgeInsets.symmetric(vertical:  10, horizontal: 5),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            bottomLeft: Radius.circular(30),
          ),
          border: Border(
            right: BorderSide(
                color: Colors.blue, width: openPrinter&&printType ? 15 : 1),
            left: BorderSide(
                color: Colors.blue, width: openPrinter&&printType ? 3 : 1),
            top: BorderSide(
                color: Colors.blue, width: openPrinter&&printType ? 3 : 1),
            bottom: BorderSide(
                color: Colors.blue, width: openPrinter&&printType ? 3 : 1),
          ),
          boxShadow: [
            openPrinter&&printType ? BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1,
              spreadRadius: 4,
              offset: const Offset(0, 0),
            ) : BoxShadow(),
          ],

        ),
        child:
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _icon(image),
            Expanded(child: ARText(
              title:title,
              size: PSize.medium,
              fontColor: AppColors.black,)),

            printType?_icon((!openPrinter) ? Icons.arrow_forward_ios_sharp : Icons
                  .arrow_downward_sharp):SizedBox(),
          ],
        )

    ),
  );
}
Widget _icon(IconData iconData) {
  return Icon(
      iconData,
      size: 30,
      color: AppColors.violet11
  );
}
