import 'package:flutter/material.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';




class ARTextField extends StatefulWidget {
  final String? hintText;
  final InputBorder? errorBorder;
  final String? errorText;
  final TextAlign textAlign;
  final bool isObscured;
  final double borderRadius;
  final VoidCallback? iconsPressed;
  final TextEditingController? controller;
  final TextInputType? textInputType;
  final GestureTapCallback? onTap;
  final Color fontColor;
  final int? maxLines;
  final bool? enabled;
  final bool? readOnly;
  final bool? isDense;
  Color? iconsColor;
  IconData? prefixIcon;
  IconData? icons;
  TextStyle? style;
  TextStyle? hintStyle;
  final PSize? textSize;
  List<TextInputFormatter>? inputFormatters;
  final InputBorder? focuseInputBorder;
  final InputBorder? enabledInputBorder;
  final EdgeInsetsGeometry? contentPadding;
  final GlobalKey<FormState>? formKey;
  final ValueChanged<String>? onChanged;
  ARTextField({
    Key? key, required this.hintText,this.errorText,this.errorBorder,this.iconsColor,this.onTap, this.style,this.hintStyle,this.textAlign=TextAlign.center,this.icons,this.prefixIcon,this.focuseInputBorder,this.contentPadding ,this.enabledInputBorder, this.onChanged,  this.isObscured = false,
    this.controller ,this.iconsPressed,this.textSize,this.fontColor=AppColors.grey,this.inputFormatters,this.readOnly=false,this.textInputType=TextInputType.text,this.enabled=true,this.isDense=false, this.formKey, this.borderRadius = 27,this.maxLines,
  }) : super(key: key);

  @override
  State<ARTextField> createState() => _ARTextFieldState();
}

class _ARTextFieldState extends State<ARTextField> {

  late  bool isObscured = widget.isObscured;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery
        .of(context)
        .orientation == Orientation.landscape;
    double fontSize = widget.textSize == PSize.large ? 18.0 : widget.textSize == PSize.medium ? 14.0 : widget.textSize == PSize.small ? 12.0 : widget.textSize==PSize.veryLarge ?20:widget.textSize==PSize.veryVeryLarge ?25:!isOrientation?14:12;
    return  Form(
      key: widget.formKey,
      child: TextFormField(
          enabled: widget.enabled,
          controller: widget.controller,
          obscureText: isObscured,
          readOnly: widget.readOnly!,
          style: widget.style??GoogleFonts.notoKufiArabic(
            color: widget.fontColor,
            fontWeight: FontWeight.w600,
            fontSize:fontSize,
            height: 1.2,
            letterSpacing: -0.02,
            decoration: TextDecoration.none,
          ),
          maxLines: !isObscured ? widget.maxLines : 1,
          textInputAction: TextInputAction.done,
          keyboardType:widget.textInputType,
          onTap:widget.onTap,

          inputFormatters: widget.inputFormatters,
          onChanged: widget.onChanged,
          textAlign: widget.textAlign,
          decoration: InputDecoration(
            isDense: widget.isDense ?? false,
            errorText: widget.errorText,
            errorBorder: widget.errorBorder,
            errorStyle: widget.hintStyle??GoogleFonts.notoKufiArabic(
              color: widget.fontColor,
              fontWeight: FontWeight.w600,
              fontSize:fontSize,
              height: 1.2,
              letterSpacing: -0.02,
              decoration: TextDecoration.none,
            ),
            contentPadding:widget.contentPadding ??  EdgeInsets.symmetric(vertical: isOrientation?size.height*0.0:size.height*0.01,horizontal: 10),
            suffixIcon: widget.icons==null?null:IconButton(icon:  Icon(widget.icons!,color: widget.iconsColor,),onPressed: widget.iconsPressed),
            prefixIcon:widget.prefixIcon==null?null:IconButton(icon:  Icon(widget.prefixIcon!,color: widget.iconsColor,),onPressed: (){
            }),
            filled: false,
            hintStyle: widget.hintStyle??GoogleFonts.notoKufiArabic(
              color: widget.fontColor,
              fontWeight: FontWeight.w600,
              fontSize:fontSize,
              height: 1.2,
              letterSpacing: -0.02,
              decoration: TextDecoration.none,
            ),
            enabledBorder: widget.enabledInputBorder ??OutlineInputBorder(
              borderSide:  BorderSide(
                  width: 1,
                  color: Theme.of(context).primaryColor
              ),
              borderRadius: BorderRadius.circular(0),
            ),
            focusedBorder:widget.focuseInputBorder ??  OutlineInputBorder(
              borderSide:  BorderSide(
                  width: 1,
                  color: Theme.of(context).primaryColor
              ),
              borderRadius: BorderRadius.circular(0),
            ),
            hintText:widget.hintText,
          )
      ),
    );
  }
}

