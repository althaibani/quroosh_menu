import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';
import '../../../../responsive_layout.dart';
import 'dialog_edit_products.dart';


class DialogAddProductsLiter extends StatefulWidget {
  const DialogAddProductsLiter({Key? key});

  @override
  dialogAddProductsLiter createState() => dialogAddProductsLiter();
}

class dialogAddProductsLiter extends State<DialogAddProductsLiter> {

  static const _kDuration = Duration(milliseconds: 100);
  static const _kCurve = Curves.ease;
  bool isExist = false;


  late CartController cartController;
  late ProductsController productsController;
  late AppDataController appDataController;
  late Size size;
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    cartController=Provider.of(context);
    productsController=Provider.of(context);
    appDataController=Provider.of(context);
    return ResponsiveLayout(
      mobileBody:mobileBody() ,
      tabletBody:tabletBody() ,
    );
  }

  Widget tabletBody() {
    return SizedBox(
        width: size.width*0.5,
        height: size.height*0.45,
        child:Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      )
                  ),
                  width: double.infinity,
                  child: ARText(title: cartController.saleItem.product_name.toString(),
                    size: PSize.medium,
                    fontColor: AppColors.white,
                  ),
                )),
            Expanded(flex: 1,
                child: Container(
                  color: AppColors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(flex: 2,
                          child:ARText(title: LocaleKeys.number_of_liters.tr(),
                            size: PSize.medium,
                            fontColor: AppColors.black,

                          )),
                      Expanded(flex:5,
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                            alignment: Alignment.center,
                            child: ARTextField(
                                controller: cartController.itemQuantityController,
                                onChanged: (value){
                                  bool a=true;
                                  try{
                                    double.parse(value);
                                  } on FormatException {
                                    a=false;
                                    ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                                  } finally {
                                    if(a){
                                      cartController.setItemQuantity(double.parse(value));
                                    }
                                  }
                                },
                                textInputType: TextInputType.number,
                                inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                                hintText: NumberConverter.convertPriceZero(cartController.saleItem.unit_quantity),
                                contentPadding: EdgeInsets.all(0),
                                textAlign: TextAlign.center,
                                enabledInputBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColors.grey),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                focuseInputBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColors.grey),
                                  borderRadius: BorderRadius.circular(20),
                                )
                            ),)),
                    ],
                  ),
                )
            ),
            Expanded(flex: 1,
                child: Container(
                  color: AppColors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(flex: 2,
                          child:ARText(title: LocaleKeys.Enter_the_price.tr(),
                            size: PSize.medium,
                            fontColor: AppColors.black,

                          )),
                      Expanded(flex:5,
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                            alignment: Alignment.center,
                            child: ARTextField(
                                controller: cartController.itemPriceController,
                                readOnly: appDataController.addLiter!,
                                onChanged: (value){
                                  bool a=true;
                                  try{
                                    double.parse(value);
                                  } on FormatException {
                                    a=false;
                                    ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                                  } finally {
                                    if(a){
                                      cartController.setItemPriceLiter(double.parse(value));                                                            }
                                  }
                                },
                                textInputType: TextInputType.number,
                                inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                                hintText: NumberConverter.convertPriceZero(cartController.saleItem.subtotal),
                                contentPadding: EdgeInsets.zero,
                                textAlign: TextAlign.center,
                                enabledInputBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColors.grey),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                focuseInputBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColors.grey),
                                  borderRadius: BorderRadius.circular(20),
                                )                          ),)),
                    ],
                  ),
                )
            ),
            Expanded(flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    )
                  ),
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () async {
                          cartController.addItemCart(appDataController);
                          Navigator.pop(context);
                        },
                        child: Container(
                          color: AppColors.purpleColor,
                          width: size.width/5,
                          alignment: Alignment.center,
                          child: ARText(title:LocaleKeys.add.tr(), size: PSize.medium,),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: size.width/5,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              border: Border.all(color: AppColors.purpleColor,width: 2)
                          ),
                          child: ARText(title:LocaleKeys.cancel.tr(), size: PSize.medium,fontColor: AppColors.purpleColor,),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ));
  }
  Widget mobileBody() {
    return SizedBox(
        height: size.height*0.45,
        child:Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(flex: 1,
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.purpleColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  )
              ),
              width: double.infinity,
              child: ARText(title: cartController.saleItem.product_name.toString(),
                size: PSize.medium,
                fontColor: AppColors.white,
              ),
            )),
        Expanded(flex: 1,
            child: Container(
              color: AppColors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 2,
                      child:ARText(title: LocaleKeys.number_of_liters.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:5,
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                        alignment: Alignment.center,
                        child: ARTextField(
                            controller: cartController.itemQuantityController,
                            onChanged: (value){
                              bool a=true;
                              try{
                                double.parse(value);
                              } on FormatException {
                                a=false;
                                ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                              } finally {
                                if(a){
                                  cartController.setItemQuantity(double.parse(value));
                                }
                              }
                            },
                            textInputType: TextInputType.number,
                            inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                            hintText: NumberConverter.convertPriceZero(cartController.saleItem.unit_quantity),
                            contentPadding: EdgeInsets.all(0),
                            textAlign: TextAlign.center,
                            enabledInputBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.grey),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            focuseInputBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.grey),
                              borderRadius: BorderRadius.circular(20),
                            )
                        ),)),
                ],
              ),
            )
        ),
        Expanded(flex: 1,
            child: Container(
              color: AppColors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 2,
                      child:ARText(title: LocaleKeys.Enter_the_price.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:5,
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                        alignment: Alignment.center,
                        child: ARTextField(
                            controller: cartController.itemPriceController,
                            readOnly: appDataController.addLiter!,
                            onChanged: (value){
                              bool a=true;
                              try{
                                double.parse(value);
                              } on FormatException {
                                a=false;
                                ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                              } finally {
                                if(a){
                                  cartController.setItemPriceLiter(double.parse(value));                                                            }
                              }
                            },
                            textInputType: TextInputType.number,
                            inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                            hintText: NumberConverter.convertPriceZero(cartController.saleItem.subtotal),
                            contentPadding: EdgeInsets.zero,
                            textAlign: TextAlign.center,
                            enabledInputBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.grey),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            focuseInputBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.grey),
                              borderRadius: BorderRadius.circular(20),
                            )                          ),)),
                ],
              ),
            )
        ),
        Expanded(flex: 1,
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.white,
              ),
              padding: EdgeInsets.symmetric(vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InkWell(
                    onTap: () async {
                      cartController.addItemCart(appDataController);
                      Navigator.pop(context);

                    },
                    child: Container(
                      color: AppColors.purpleColor,
                      width: size.width/2.5,
                      alignment: Alignment.center,
                      child: ARText(title:LocaleKeys.add.tr(), size: PSize.medium,),
                    ),
                  ),
                  InkWell(
                    onTap: () async {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: size.width/2.5,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColors.purpleColor,width: 2)
                      ),
                      child: ARText(title:LocaleKeys.cancel.tr(), size: PSize.medium,fontColor: AppColors.purpleColor,),
                    ),
                  ),
                ],
              ),
            )),
      ],
    ));
  }
  quantumItem(int quantum) {
    return InkWell(
      onTap: () {
        cartController.setItemQuantity(double.parse(quantum.toString()));
      },
      child: Container(
        height:size.height * 0.05,
         width:size.width * 0.035,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(5),
        ),
        margin: EdgeInsets.only(right: size.width * 0.003,),
        child: ARText(
          title: quantum.toString(),
          size: PSize.small,
          fontColor: AppColors.white,
        ),
      ),

    );
  }

}
addProductLiter(BuildContext context) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogAddProductsLiter());},
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: Duration(milliseconds: 500),
  ):showModalBottomSheet(
  shape: const RoundedRectangleBorder(
  borderRadius: BorderRadius.vertical(
  top: Radius.circular(100.0))),
  context: context,
  isScrollControlled: true,
  builder: (context) =>
  SingleChildScrollView(
  child: DialogAddProductsLiter(),
  )
  );
}