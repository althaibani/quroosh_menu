import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';






class DialogPinCode  extends StatefulWidget {
  final bool returned,cart;
  final VoidCallback? onTap;
  const DialogPinCode({Key? key, required this.returned,this.cart=false,this.onTap}) : super(key: key);
  @override
  _DialogPinCode createState() => _DialogPinCode();
}
class _DialogPinCode extends State<DialogPinCode> {
  final pinCodeController = TextEditingController();

  late bool isOrientation;
  late Size size ;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    CartController cartController=Provider.of(context);
    return Container(

      width: isOrientation ? size.width * 0.45 : size.width * 0.8,
      height: isOrientation ? size.height * 0.38 : size.height * 0.35,
      alignment: Alignment.center,
      decoration:BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(29)
      ),
      child:
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
        Expanded(flex:1
        ,child:Container(
            width: double.infinity,
            alignment: Alignment.center,
              decoration:BoxDecoration(
                  color: AppColors.purpleColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  )
              ),
              child: ARText(title: LocaleKeys.Enter_the_password.tr() ,size: PSize.large,fontColor: AppColors.white,)
          )),
          Expanded(flex:2
              ,child:Container(
                margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                alignment: Alignment.center,
                child:ARTextField(
              controller: pinCodeController,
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
          )),
          Expanded(flex:1
            ,child: Container(
            alignment: Alignment.center,

            padding: EdgeInsets.only(left: size
                .width * 0.02, right: size
                .width * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(onTap: () async {
                  UserLoginController user = UserLoginController();
                  if (widget.cart) {
                    if (await user.getSettingPassword(pinCodeController.text, cart: true)) {
                      Navigator.pop(context);
                      widget.onTap?.call();
                    } else {
                      ToastWidget.getToastModel(LocaleKeys.Wrong_word.tr(), context);
                    }
                  } else {
                    if (await user.getSettingPassword(pinCodeController.text, returned: widget.returned)) {
                      Navigator.pop(context);

                    } else {
                      ToastWidget.getToastModel(LocaleKeys.Wrong_word.tr(), context);
                    }
                  }
                },child:
                Container(
                    width: isOrientation ? size.width * 0.2 : size.width * 0.28,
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
          ))
        ],
      )
      ,);
  }
}
dialogPinCode(BuildContext context,bool returned,{bool cart=false,VoidCallback? onTap}) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child:DialogPinCode(returned: returned,cart:cart,onTap:onTap));
    },
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}