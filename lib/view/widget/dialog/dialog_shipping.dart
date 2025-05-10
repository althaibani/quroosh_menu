import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';




class DialogShipping  extends StatefulWidget {

  @override
  _DialogShipping createState() => _DialogShipping();
}
class _DialogShipping extends State<DialogShipping> {

  late bool isOrientation;
  late Size size ;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    CartController cartController=Provider.of(context);
    return Container(

      width: isOrientation ? size
          .width * 0.45 : size
          .width * 0.65,
      height: isOrientation ? size
          .height * 0.38 : size
          .height * 0.35,
      alignment: Alignment.center,
      decoration:BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(29)
      ),
      child:
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: size
                .height * 0.08,
            width: double.infinity,
            alignment: Alignment.center,
              decoration:BoxDecoration(
                  color: AppColors.purpleColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  )
              ),

              child: ARText(title: LocaleKeys.Shipping.tr() ,size: PSize.large,fontColor: AppColors.white,)
          ),
          Container(
            width: size.width * 0.3,
            height: size.height * 0.2,
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SizedBox(height: size.height * 0.005),
                    ARText(title:LocaleKeys.Shipping.tr(),
                        size: PSize.large,
                      fontColor: AppColors.black,
                    ),
                    SizedBox(height: size.height * 0.005),
                    SizedBox(
                      width: isOrientation ? size.width * 0.24 : size.width *
                          0.35,
                      child: ARTextField(
                        controller: cartController.shippingController,
                        onChanged: (value){},
                        textInputType: TextInputType.number,
                        inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                        hintText: "",
                        contentPadding: EdgeInsets.all(0),
                        textAlign: TextAlign.center,
                        enabledInputBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.grey),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focuseInputBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.grey),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ],
                ),

              ],
            ),
          ),
          Container(
            alignment: Alignment.center,

            padding: EdgeInsets.only(left: size
                .width * 0.02, right: size
                .width * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(onTap: () async{
                  String as = cartController.shippingController.text.toString();
                  bool a = true;
                  try {
                    double.parse(as);
                  } on FormatException {
                    setState(() {
                      a = false;
                    });
                    ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                  } finally {
                    if (a) {
                      cartController.setShipping(double.parse(as));
                      Navigator.pop(context);
                    }
                  }
                },child:
                Container(
                    width: isOrientation ? size
                        .width * 0.2 : size
                        .width * 0.28,
                    decoration:BoxDecoration(
                        color: AppColors.purpleColor,
                        borderRadius: BorderRadius.circular(10)
                    ),
                    height: size.height * 0.06,
                    alignment: Alignment.center,
                    child: ARText(title: LocaleKeys.ok.tr()  ,size: PSize.small,fontColor: AppColors.white,)
                )),
                InkWell(onTap: () {
                  Navigator.pop(context);
                  },child:
                Container(
                  width: isOrientation ? size
                      .width * 0.2 : size
                      .width * 0.28,
                  decoration:BoxDecoration(
                    color: AppColors.purpleColor,
                      borderRadius: BorderRadius.circular(10)
                  ),
                  height: size.height * 0.06,
                  alignment: Alignment.center,
                    child: ARText(title: LocaleKeys.cancel.tr()  ,size: PSize.small,fontColor: AppColors.white,)
                ))

              ],),
          )
        ],
      )
      ,);
  }
}
dialogShipping(BuildContext context) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child:DialogShipping());
    },
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}