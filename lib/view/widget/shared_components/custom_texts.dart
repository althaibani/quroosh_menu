import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import '../../../style/app_style.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';


class ARText extends StatelessWidget {
  final String title;
  final PSize size;
  final TextDecoration? decoration;
  final FontWeight fontWeight;
  final Color fontColor;
  final int maxLines;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  const ARText({Key? key, required this.title, required this.size,this.mainAxisAlignment=MainAxisAlignment.center,this.crossAxisAlignment=CrossAxisAlignment.center,
    this.fontColor = AppColors.white,
    this.fontWeight = FontWeight.w700,this.maxLines=1, this.overflow,this.decoration=TextDecoration.none,this.textAlign=TextAlign.center}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double fontSize = size == PSize.large ? 18.0 : size == PSize.medium ? 14.0 : size == PSize.small ? 12.0 : size==PSize.veryLarge ?20:size==PSize.veryVeryLarge ?25:size==PSize.veryVeryVeryLarge ?35:10;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: mainAxisAlignment??MainAxisAlignment.start,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Flexible(child: Text(title,textAlign: textAlign,
      maxLines: maxLines,
      style: TextStyle(
          color: fontColor,
          fontWeight: fontWeight,
          fontFamily: "Almarai",
          fontSize:fontSize,
          decoration: decoration,
        )
        )),
      ],
    );
  }

}


enum PSize {
  veryLarge,
  veryVeryLarge,
  veryVeryVeryLarge,
  large,
  medium,
  small,
  verySmall,
  caption
}

class PrText extends StatelessWidget {
  final String title;
  final double size;
  final TextDecoration? decoration;
  final FontWeight fontWeight;
  Color? color;
  int? maxLines;
  final MainAxisAlignment? mainAxisAlignment;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  PrText({Key? key, required this.title,  this.size=12, this.color=AppColors.black,this.maxLines=2,this.mainAxisAlignment=MainAxisAlignment.start,
    this.fontWeight = FontWeight.bold, this.overflow,this.decoration=TextDecoration.none,this.textAlign=TextAlign.center}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: mainAxisAlignment!,
      children: [
        Flexible(child: Text(title.toString(),
          maxLines: maxLines,
          style:   GoogleFonts.notoKufiArabic(
            color: color,
            fontWeight: fontWeight,
            fontSize:size,
            height: 1.2,
            letterSpacing: -0.02,
            decoration: decoration,
          ) )),
      ],
    );
  }
}
