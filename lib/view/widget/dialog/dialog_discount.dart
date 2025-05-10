import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';



class DialogDiscount  extends StatelessWidget {
  late bool isOrientation;
  late Size size ;
  late AppDataController appDataController ;
  late CartController cartController ;

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    appDataController=Provider.of(context);
    cartController=Provider.of(context);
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
              child: ARText(title: LocaleKeys.discount.tr() ,size: PSize.large,fontColor: AppColors.white,)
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(height: size.height * 0.005),
                    ARText(title:LocaleKeys.discount.tr(),
                      fontColor: AppColors.black,
                      size: PSize.large,
                    ),
                    SizedBox(height: size.height * 0.005),
                    SizedBox(
                      width: isOrientation ? size.width * 0.24 : size.width * 0.35,
                      child:ARTextField(
                        controller: cartController.discountController,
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            cartController.setPctDiscount();
                          },
                          child: Container(
                            width: isOrientation ? size.width * 0.02 : size
                                .width * 0.04,
                            height: isOrientation ? size.height * 0.04 : size
                                .width * 0.04,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: Colors.black87, width: 1)),
                            child: Icon(Icons.check, size: isOrientation ?
                            size.width * 0.02 : size.width * 0.035,
                              color: cartController.sales.pctDis==1? AppColors.purpleColor
                                  : Colors.white,),
                          ),
                        ),
                        SizedBox(width: size.width * 0.005),
                        Text(
                          '%',
                          style: TextStyle(
                              fontFamily: "Cairo",
                              color: AppColors.purpleColor,
                              fontSize: isOrientation ? size.width * 0.02 : size
                                  .width * 0.04,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * 0.02),
                  ],
                ),
                SizedBox(height: size.height * 0.04),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    discountsButton("5"),
                    discountsButton("10"),
                    discountsButton("15"),
                    discountsButton("25"),
                    discountsButton("50"),
                    discountsButton("75"),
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
                  String as = cartController.discountController.text.toString();
                  bool a = true;
                  try {
                    double.parse(as);
                  } on FormatException {
                    a = false;
                    ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                  } finally {
                    if (a) {
                      double maxDiscount=double.parse(appDataController.appData.maxDiscount.toString());
                      maxDiscount=maxDiscount<=0?100.0:maxDiscount;
                      double maxTotalDiscount=maxDiscount==100.0?cartController.sales.grand_total
                          :cartController.getGrandTotalDiscount(double.parse(maxDiscount.toString()));
                      print(maxDiscount);
                      if(cartController.sales.pctDis==1){
                       if(double.parse(as) <= maxDiscount){
                         if(double.parse(as)<100){
                           cartController.setDiscount(double.parse(as));
                           Navigator.pop(context);
                         }else{
                           ToastWidget.getToastModel(LocaleKeys.discount_greater_than_amount.tr(), context);
                         }
                       }else{
                         ToastWidget.getToastModel("${LocaleKeys.Permissible_discount_rate.tr()} %$maxDiscount",context);
                       }
                     }else{
                        if(double.parse(as) <= maxTotalDiscount){
                          if(double.parse(as)<cartController.sales.total){
                            cartController.setDiscount(double.parse(as));
                            Navigator.pop(context);
                          }else{
                            ToastWidget.getToastModel(LocaleKeys.discount_greater_than_amount.tr(), context);
                          }
                        }else{
                          ToastWidget.getToastModel("${LocaleKeys.Permissible_discount.tr()} $maxTotalDiscount",context);
                        }
                      }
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
  discountsButton(percentage) {
    return InkWell(
      onTap: () async{
        cartController.setDiscountsButton(percentage);
      },
      child: Container(
          alignment: Alignment.center,
          width:
          isOrientation?size.width * 0.035:size.height * 0.05,
          height:
          isOrientation?size.width * 0.035:size.height * 0.05,
          decoration: BoxDecoration(
              border: Border.all(
                width: 2,
                color:AppColors.purpleColor,
              ),

              borderRadius:

              BorderRadius.circular(100)),
          child: ARText(title: "%$percentage"  ,size: PSize.small,fontColor: AppColors.purpleColor,)
      ),
    );
  }
}
dialogDiscount(BuildContext context) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child:DialogDiscount());
    },
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}