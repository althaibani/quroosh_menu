import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../style/app_style.dart';
import 'custom_textfield.dart';
import 'custom_texts.dart';


class ARTitleWithField extends StatelessWidget {
  final String title;
  final TextEditingController? controller;
  final TextDecoration? decoration;
  final FontWeight fontWeight;
  final Color fontColor;
  final int maxLines;
  final String? hintText;
  final Widget? child;
  final Color? color;
  final double? width;
  final double? height;
  final bool? readOnly;
  final bool? mandatory;
  final VoidCallback? iconsPressed;
  Color? iconsColor;
  Color? fieldColor;
  IconData? icons;
  List<TextInputFormatter>? inputFormatters;
  final TextInputType? textInputType;
  final ValueChanged<String>? onChanged;
  final TextAlign? textAlign;
  ARTitleWithField({Key? key, required this.title, this.inputFormatters,this.icons,this.iconsColor,this.iconsPressed,this.fieldColor,
    this.fontColor = AppColors.white,this.readOnly=false,this.width,this.height,this.mandatory=false,
    this.textInputType=TextInputType.text,this.hintText,this.onChanged,this.child,
    this.fontWeight = FontWeight.w700,this.color,this.maxLines=1,this.decoration=TextDecoration.none,this.textAlign=TextAlign.center, this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
//    double fontSize = fontSize == PSize.large ? 18.0 : fontSize == PSize.medium ? 14.0 : fontSize == PSize.small ? 12.0 : fontSize==PSize.veryLarge ?20:fontSize==PSize.veryVeryLarge ?25:fontSize==PSize.veryVeryVeryLarge ?35:10;

  Size size=MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ARText(
                title:title,
                size: PSize.small,
                fontColor: AppColors.black,
              ),
              mandatory!?ARText(
                title:" *",
                size: PSize.small,
                fontColor: AppColors.red,
              ):Container(),
            ],
          ),
          child??Container(
              width: width??size.width/4.5,
              height: height??size.height*0.07,
              alignment:Alignment.center,

              margin: EdgeInsets.symmetric(vertical: size.height * 0.005),
              decoration: BoxDecoration(
                  color: readOnly!?Colors.grey.shade300:color??Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.grey)
              ),
              child:
              ARTextField(
                onChanged: onChanged,
                onTap: () {
                },
                controller: controller,
                textInputType:textInputType,
                inputFormatters: inputFormatters,
                hintText: hintText??"",
                readOnly: readOnly,
                textAlign: textAlign!,
                icons: icons,
                iconsColor: iconsColor,
                iconsPressed: iconsPressed,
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

}

