import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/view/screen/categories_screen/widget/categories_item.dart';
import 'package:quroosh_menu/view/screen/products_screen/widget/promo_item.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';
import '../../../../model/database/database_model/units.dart';
import '../../../../responsive_layout.dart';


class DialogAddPromo extends StatefulWidget {
  const DialogAddPromo({Key? key});

  @override
  dialogAddPromo createState() => dialogAddPromo();
}

class dialogAddPromo extends State<DialogAddPromo> {

  static const _kDuration = Duration(milliseconds: 100);
  static const _kCurve = Curves.ease;
  bool isExist = false;


  late CartController cartController;
  late AppDataController appDataController;
  late Size size;
  late String promoType;
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    cartController=Provider.of(context);
    appDataController=Provider.of(context);
    promoType=cartController.saleItem.promo_type.toString();
    return ResponsiveLayout(
      mobileBody:mobileBody() ,
      tabletBody:tabletBody() ,
    );
  }

  Widget tabletBody() {
    return SizedBox(
      height: promoType=="3"||promoType=="9"||promoType=="7"?
      size.height:size.height*0.8,
      child: Column(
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
                width: size.width*0.5,
                child: ARText(title: cartController.saleItem.product_name.toString(),
                  size: PSize.medium,
                  fontColor: AppColors.white,
                ),
              )),
          Expanded(flex: 1,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    )
                ),
                width: size.width*0.5,
                child: ARText(title:LocaleKeys.buy.tr() ,
                  size: PSize.medium,
                  fontColor: AppColors.black,
                ),
              )),
          Expanded(flex: 2,
              child:Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                  ),
                  width: size.width*0.5,
                  child: cartController.saleItem.promoItem!=null?ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: size.height * 0.0),
                      scrollDirection: Axis.horizontal,
                      itemCount: cartController.saleItem.promoItem!.length,
                      itemBuilder: (context, index) {
                        return !cartController.saleItem.promoItem![index].free_promo?SizedBox(
                            height: size.height * 0.15,
                            width: size.width * 0.14,
                            child:PromoItemWidget(
                              image: cartController.saleItem.promoItem![index].image.toString(),
                              name: cartController.saleItem.promoItem![index].product_name.toString(),
                              price: cartController.saleItem.promoItem![index].unit_price.toString(),
                              onTapCallback: () async{
                              },
                            )):Container();

                      }):Container()
              ) ),
          Expanded(flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                ),
                width: size.width*0.5,
                child: ARText(title:promoType=="3"||promoType=="9"||promoType=="7"?LocaleKeys.get.tr():"${LocaleKeys.get_discount.tr()} ${cartController.saleItem.promo_percentageOff??""} ${promoType!="3"&&promoType!="9"&&promoType!="7"&&promoType!="10"&&promoType!="11"?"%":""}",
                  size: PSize.medium,
                  fontColor: AppColors.black,
                ),
              )
          ),
          promoType=="3"||promoType=="9"||promoType=="7"?Expanded(flex: 2,
              child:Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                  ),
                  width: size.width*0.5,
                  child: ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: size.height * 0.0),
                      scrollDirection: Axis.horizontal,
                      itemCount: cartController.saleItem.promoItem!.length,
                      itemBuilder: (context, index) {
                        return cartController.saleItem.promoItem![index].free_promo?SizedBox(
                            height: size.height * 0.15,
                            width: size.width * 0.14,
                            child:PromoItemWidget(
                              image: cartController.saleItem.promoItem![index].image.toString(),
                              name: cartController.saleItem.promoItem![index].product_name.toString(),
                              price: cartController.saleItem.promoItem![index].unit_price.toString(),
                              onTapCallback: () async{
                              },
                            )):Container();

                      })
              ) ):SizedBox(),
          Expanded(flex: 1,
              child: Container(
                color: AppColors.white,
                width: size.width*0.5,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(flex: 1,
                        child:ARText(title: LocaleKeys.quantum.tr(),
                          size: PSize.medium,
                          fontColor: AppColors.black,

                        )),
                    Expanded(flex:4,child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: (){
                              cartController.increaseItemQuantity();
                            },
                            child: Icon(
                                Icons.add_circle,
                                color: Colors.lightBlue,
                                size: size.width * 0.03
                            ),
                          ),
                          Expanded(child: Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: size.width * 0.001),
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
                                )                          ),)),
                          InkWell(
                            onTap: (){
                              cartController.decreaseItemQuantity();
                            },
                            child: Icon(
                                Icons.remove_circle,
                                color: Colors.red,
                                size: size.width * 0.03
                            ),
                          )

                        ],
                      ),)),
                  ],
                ),
              )
          ),
          Expanded(flex: 1,
              child: Container(
                color: AppColors.white,
                width: size.width*0.5,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(flex: 1,
                        child:ARText(title: LocaleKeys.total.tr(),
                          size: PSize.medium,
                          fontColor: AppColors.black,

                        )),
                    Expanded(flex:4,child:
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                      alignment: Alignment.center,
                      child: ARTextField(
                          readOnly: true,
                          onChanged: (value){},
                          hintText: NumberConverter.convertPriceZero(cartController.saleItem.subtotal),
                          contentPadding: EdgeInsets.all(0),
                          textAlign: TextAlign.center,
                          enabledInputBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColors.grey),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          focuseInputBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColors.grey),
                            borderRadius: BorderRadius.circular(20),
                          )),)
                    ),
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
                padding: EdgeInsets.symmetric(vertical: size.height*0.02),
                width: size.width*0.5,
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
      ),
    );  }
  Widget mobileBody() {
    return SizedBox(
      height: promoType=="3"||promoType=="9"||promoType=="7"?
      size.height*0.9:size.height*0.8,
      child: Column(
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
                decoration: BoxDecoration(
                  color: AppColors.white,
                ),
                width: double.infinity,
                child: ARText(title:LocaleKeys.buy.tr() ,
                  size: PSize.medium,
                  fontColor: AppColors.black,
                ),
              )),
          Expanded(flex: 2,
              child:Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                  ),
                  child: cartController.saleItem.promoItem!=null?ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: size.height * 0.0),
                      scrollDirection: Axis.horizontal,
                      itemCount: cartController.saleItem.promoItem!.length,
                      itemBuilder: (context, index) {
                        return !cartController.saleItem.promoItem![index].free_promo?SizedBox(
                            width: size.width /2.2,
                            child:PromoItemWidget(
                              image: cartController.saleItem.promoItem![index].image.toString(),
                              name: cartController.saleItem.promoItem![index].product_name.toString(),
                              price: cartController.saleItem.promoItem![index].unit_price.toString(),
                              onTapCallback: () async{
                              },
                            )):Container();

                      }):Container()
              ) ),
          Expanded(flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                ),
                width: double.infinity,
                child: ARText(title:promoType=="3"||promoType=="9"||promoType=="7"?LocaleKeys.get.tr():"${LocaleKeys.get_discount.tr()} ${cartController.saleItem.promo_percentageOff??""} ${promoType!="3"&&promoType!="9"&&promoType!="7"&&promoType!="10"&&promoType!="11"?"%":""}",
                  size: PSize.medium,
                  fontColor: AppColors.black,
                ),
              )),
          promoType=="3"||promoType=="9"||promoType=="7"?
          Expanded(flex: 2,
              child:Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                  ),
                  child: ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: size.height * 0.0),
                      scrollDirection: Axis.horizontal,
                      itemCount: cartController.saleItem.promoItem!.length,
                      itemBuilder: (context, index) {
                        return cartController.saleItem.promoItem![index].free_promo?SizedBox(
                            width: size.width /2.2,

                            child:PromoItemWidget(
                              image: cartController.saleItem.promoItem![index].image.toString(),
                              name: cartController.saleItem.promoItem![index].product_name.toString(),
                              price: cartController.saleItem.promoItem![index].unit_price.toString(),
                              onTapCallback: () async{
                              },
                            )):Container();

                      })
              ) ):SizedBox(),
          Expanded(flex: 1,
              child: Container(
                color: AppColors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(flex: 2,
                        child:ARText(title: LocaleKeys.quantum.tr(),
                          size: PSize.medium,
                          fontColor: AppColors.black,

                        )),
                    Expanded(flex:5,child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: (){
                              cartController.increaseItemQuantity();
                            },
                            child: Icon(
                                Icons.add_circle,
                                color: Colors.lightBlue,
                                size: 30
                            ),
                          ),
                          Expanded(child: Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: size.width * 0.001),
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
                                )                          ),)),
                          InkWell(
                            onTap: (){
                              cartController.decreaseItemQuantity();
                            },
                            child: Icon(
                                Icons.remove_circle,
                                color: Colors.red,
                                size: 30
                            ),
                          )

                        ],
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
                        child:ARText(title: LocaleKeys.total.tr(),
                          size: PSize.medium,
                          fontColor: AppColors.black,

                        )),
                    Expanded(flex:5,child:
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                      alignment: Alignment.center,
                      child: ARTextField(
                          readOnly: true,
                          onChanged: (value){},
                          hintText: NumberConverter.convertPriceZero(cartController.saleItem.subtotal),
                          contentPadding: EdgeInsets.all(0),
                          textAlign: TextAlign.center,
                          enabledInputBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColors.grey),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          focuseInputBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColors.grey),
                            borderRadius: BorderRadius.circular(20),
                          )),)
                    ),
                  ],
                ),
              )
          ),
          Expanded(flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                ),
                padding: EdgeInsets.symmetric(vertical: size.height*0.02),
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
      ),
    );
  }

}
addPromo(BuildContext context) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogAddPromo());},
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
            child: DialogAddPromo(),
          )
  );
}