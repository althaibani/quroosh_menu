import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


myTextFielda(BuildContext context,eText, myController, onChanged,
    {double? width,int? maxLines,child,TextInputType textInputType=TextInputType.text,Color? color,List<TextInputFormatter>? inputFormatters,bool readOnly=false,String? errorText,String hintText="",bool mandatory=false}) {
  Size size = MediaQuery.of(context).size;
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return Container(
    margin: EdgeInsets.symmetric(vertical: size.height * 0.005,horizontal: size.width * 0.01),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ARText(
              title:eText,
              size: PSize.small,
              fontColor: AppColors.black,
            ),
            mandatory?ARText(
              title:" *",
              size: PSize.small,
              fontColor: AppColors.red,
            ):Container(),
          ],
        ),
        child??Container(
            width: width??size.width/4.5,
            margin: EdgeInsets.symmetric(vertical: size.height * 0.005),
            decoration: BoxDecoration(
              color: readOnly?Colors.grey.shade300:color??Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.grey)
            ),
            child:
            ARTextField(
              onChanged: onChanged,
              onTap: () {
              },
              controller: myController,
              textInputType:textInputType,
              inputFormatters: inputFormatters,
              hintText: hintText,
              style:isOrientation?Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: AppColors.grey1
              ):Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: AppColors.grey1
              ),
              hintStyle:isOrientation?Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: AppColors.grey1
              ):Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: AppColors.grey1
              ),
              readOnly: readOnly,
              textAlign: TextAlign.start,
              enabledInputBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(0),
              ),
              focuseInputBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(0),
              ),
              contentPadding: EdgeInsets.symmetric(
                  vertical: 0, horizontal: 5),
            )),
      ],),
  );
}



dropdownBuilder(BuildContext context,name) {
  return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: ARText(
        title:name,
        size: PSize.small,
        fontColor: AppColors.black,
      ),
  );
}
