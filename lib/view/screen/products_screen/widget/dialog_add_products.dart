import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';
import '../../../../model/database/database_model/units.dart';
import '../../../../responsive_layout.dart';
import 'dialog_edit_products.dart';


class DialogAddProducts extends StatefulWidget {
  const DialogAddProducts({Key? key});

  @override
  dialogAddProducts createState() => dialogAddProducts();
}

class dialogAddProducts extends State<DialogAddProducts> {

  static const _kDuration = Duration(milliseconds: 100);
  static const _kCurve = Curves.ease;
  bool isExist = false;


  late CartController cartController;
  late AppDataController appDataController;
  late ProductsController productsController;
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
    return Column(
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
              color: AppColors.white,
              width: size.width*0.5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: appDataController.appData.editPrice?3:1,
                      child:ARText(title: LocaleKeys.price.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:appDataController.appData.editPrice?7:4,child: Container(
                    margin: EdgeInsets.symmetric(horizontal: appDataController.appData.editPrice?
                    size.width * 0.001:size.width * 0.025),
                    alignment: Alignment.center,
                    child: ARTextField(
                        controller: cartController.itemPriceController,
                        readOnly: !appDataController.appData.editPrice,
                        onChanged: (value){
                          bool a=true;
                          try{
                            double.parse(value);
                          } on FormatException {
                            a=false;
                            ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                          } finally {
                            if(a){
                              cartController.setItemPrice(double.parse(value));                                                            }
                          }
                        },
                        textInputType: TextInputType.number,
                        inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                        hintText: NumberConverter.convertPriceZero(cartController.saleItem.unit_price),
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
                  appDataController.appData.editPrice?Expanded(flex: 2,
                      child:  Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          InkWell(
                            onTap: (){
                              editProduct(context);
                            },
                            child: Container(
                              width: size.width * 0.03,
                              height:size.width * 0.03,
                              decoration:  BoxDecoration(
                                  color: AppColors.purpleColor,
                                  borderRadius: BorderRadius.circular(100)
                              ),
                              child: Icon(Icons.edit,color: Colors.white,
                                size: size.width*0.02,),
                            ),
                          )
                        ],
                      )):Container(),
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
                      child:ARText(title: LocaleKeys.total_Quantity.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:4,child: Container(
                    margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                    alignment: Alignment.center,
                    child: ARTextField(
                        readOnly: true,
                        onChanged: (value){},
                        hintText: NumberConverter.convertPrice(cartController.saleItem.totalQuantity),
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
            )),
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
        Expanded(child:
        Container(
          width: size.width*0.5,
          padding: EdgeInsets.symmetric(horizontal:size.width * 0.025),
          color: AppColors.white,
          alignment: Alignment.center,
          child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  quantumItem(1),
                  quantumItem(2),
                  quantumItem(3),
                  quantumItem(4),
                  quantumItem(5),
                  quantumItem(6),
                  quantumItem(7),
                  quantumItem(8),
                  quantumItem(9),
                  quantumItem(10),
                  quantumItem(11),
                  quantumItem(12),
                  quantumItem(13),
                  quantumItem(14),
                  quantumItem(15),
                  quantumItem(16),
                  quantumItem(17),
                  quantumItem(18),
                  quantumItem(19),
                  quantumItem(20),
                ],)


          ),
        ),),
        cartController.productVariantsList.isNotEmpty?Expanded(flex: 1,
            child: Container(
              color: AppColors.white,
              width: size.width*0.5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 1,
                      child:ARText(title: LocaleKeys.product_variants.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:4,child: ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: size.height * 0.0),
                      scrollDirection: Axis.horizontal,
                      itemCount: cartController.productVariantsList.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                            onTap: ()async{
                              await cartController.setProductVariants(cartController.productVariantsList[index]);
                              cartController.setProductVariantsPrice();
                            },
                            child:
                            Container(
                              height: size.height*0.05,
                              width: size.width*0.07,
                              alignment: Alignment.center,
                              margin: EdgeInsets.symmetric(horizontal: size.width*0.005),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color:  cartController.productVariants.id==cartController.productVariantsList[index].id?AppColors.white:AppColors.red,
                                  border: Border.all(
                                      color: AppColors.red
                                  )
                              ),
                              child: ARText(title:
                              cartController.productVariantsList[index].name.toString(),
                              size: PSize.small,
                              fontColor: cartController.productVariants.id==cartController.productVariantsList[index].id?AppColors.red:AppColors.white,)
                            ));

                      })
                  ),
                ],
              ),
            )):SizedBox(),
        Expanded(flex: 1,
            child: Container(
              color: AppColors.white,
              width: size.width*0.5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 1,
                      child:ARText(title: LocaleKeys.unit_type.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:4,child: cartController.unitsList.length>1?
                  Container(
                    decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,borderRadius: BorderRadius.circular(6),
                        border: Border.all(color:Theme.of(context).primaryColor, width: 1.3)

                    ),
                    margin: EdgeInsets.symmetric(horizontal: size.width * 0.025,vertical:10 ),
                    alignment: Alignment.center,
                    child: DropdownSearch<Units>(
                      items: cartController.unitsList,
                      popupProps: PopupPropsMultiSelection.menu(
                        showSelectedItems: true,
                        itemBuilder: (BuildContext context, ca,bool isSelected){
                          return itemBuilderWidget(context,null, ca.name,null, isSelected);
                        },
                        constraints :  BoxConstraints(maxHeight: cartController.unitsList.length*size.height*0.07),
                        showSearchBox: false,
                      ),
                      onChanged: (value){
                        cartController.setUnits(value!);
                      },
                      dropdownBuilder:(context, unitsSelection){
                        return dropdownBuilderWidget(cartController.unitsList.isNotEmpty?unitsSelection!.name??"":"",size);
                      },
                      compareFn: (item, sItem) => item.name== sItem.name,
                      selectedItem: cartController.unitsValue,
                      itemAsString:(u) => "${u.name}",
                      dropdownButtonProps: const DropdownButtonProps(isVisible: true),
                      dropdownDecoratorProps:DropDownDecoratorProps()),

                  ):
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                    alignment: Alignment.center,
                    child: ARTextField(
                        readOnly: true,
                        onChanged: (value){},
                        hintText: cartController.saleItem.unit_name.toString(),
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
            )),
        Expanded(flex: 1,
            child: Container(
              color: AppColors.white,
              width: size.width*0.5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 1,
                      child:ARText(title: LocaleKeys.tax_rate.tr(),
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
                        hintText: cartController.saleItem.tax.toString(),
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
            )),
        Expanded(flex: 1,
            child: Container(
              color: AppColors.white,
              width: size.width*0.5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ARText(title: LocaleKeys.product_tax.tr(),
                              size: PSize.medium,
                              fontColor: AppColors.black,),
                            SizedBox(width: 10,),
                            ARText(title: NumberConverter.convertPriceZero(cartController.saleItem.item_tax),
                              size: PSize.medium,
                              fontColor: AppColors.black,),
                          ],),
                        SizedBox(width: 10,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ARText(title: LocaleKeys.net_unit_price.tr(),
                              size: PSize.medium,
                              fontColor: AppColors.black,),
                            SizedBox(width: 10,),
                            ARText(title: NumberConverter.convertPriceZero(cartController.saleItem.net_unit_price*cartController.saleItem.unit_quantity),
                              size: PSize.medium,
                              fontColor: AppColors.black,),
                          ],),
                      ]),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ARText(title: LocaleKeys.total.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,),
                      SizedBox(width: 10,),
                      ARText(title: NumberConverter.convertPriceZero(cartController.saleItem.subtotal),
                        size: PSize.medium,
                        fontColor: AppColors.black,),
                    ],),

                ],
              ),
            )),
        Expanded(flex: 1,
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  )
              ),
              width: size.width*0.5,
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
    );  }
  Widget mobileBody() {
    return SizedBox(
        height: cartController.productVariantsList.isNotEmpty?size.height*0.65:size.height*0.6,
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
              padding: EdgeInsets.symmetric(vertical: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: appDataController.appData.editPrice?3:2,
                      child:ARText(title: LocaleKeys.price.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:appDataController.appData.editPrice?7:5,child: Container(
                    margin: EdgeInsets.symmetric(horizontal: appDataController.appData.editPrice?size.width * 0.001:size.width * 0.025),
                    alignment: Alignment.center,
                    child: ARTextField(
                        controller: cartController.itemPriceController,
                        readOnly: !appDataController.appData.editPrice,
                        onChanged: (value){
                          bool a=true;
                          try{
                            double.parse(value);
                          } on FormatException {
                            a=false;
                            ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                          } finally {
                            if(a){
                              cartController.setItemPrice(double.parse(value));                                                            }
                          }
                        },
                        textInputType: TextInputType.number,
                        inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                        hintText: NumberConverter.convertPriceZero(cartController.saleItem.unit_price),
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
                  appDataController.appData.editPrice?Expanded(flex: 2,
                      child:  Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          InkWell(
                            onTap: (){
                              editProduct(context);
                            },
                            child: Container(
                              decoration:  BoxDecoration(
                                  color: AppColors.purpleColor,
                                  borderRadius: BorderRadius.circular(100)
                              ),
                              padding: EdgeInsets.all(5),
                              child: Icon(Icons.edit,color: Colors.white,
                                size: 25,),
                            ),
                          )
                        ],
                      )):SizedBox(),
                ],
              ),
            )
        ),
        Expanded(flex: 1,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2),
              color: AppColors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 2,
                      child:ARText(title: LocaleKeys.total_Quantity.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:5,child: Container(
                    margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                    alignment: Alignment.center,
                    child: ARTextField(
                        readOnly: true,
                        onChanged: (value){},
                        hintText: NumberConverter.convertPrice(cartController.saleItem.totalQuantity),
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
            )),
        Expanded(flex: 1,
            child: Container(
              color: AppColors.white,
              padding: EdgeInsets.symmetric(vertical: 2),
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
        cartController.productVariantsList.isNotEmpty?Expanded(flex: 1,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2),
              color: AppColors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 2,
                      child:ARText(title: LocaleKeys.product_variants.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:5,child: ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: 5),
                      scrollDirection: Axis.horizontal,
                      itemCount: cartController.productVariantsList.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                            onTap: ()async{
                              await cartController.setProductVariants(cartController.productVariantsList[index]);
                              cartController.setProductVariantsPrice();
                            },
                            child:
                            Container(
                                alignment: Alignment.center,
                                margin: EdgeInsets.symmetric(horizontal: size.width*0.005),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color:  cartController.productVariants.id==cartController.productVariantsList[index].id?AppColors.white:AppColors.red,
                                    border: Border.all(
                                        color: AppColors.red
                                    )
                                ),
                                padding: EdgeInsets.all(5),
                                child: ARText(title:
                                cartController.productVariantsList[index].name.toString(),
                                  size: PSize.small,
                                  fontColor: cartController.productVariants.id==cartController.productVariantsList[index].id?AppColors.red:AppColors.white,)
                            ));

                      })
                  ),
                ],
              ),
            )):SizedBox(),
        Expanded(flex: 1,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2),
              color: AppColors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 2,
                      child:ARText(title: LocaleKeys.unit_type.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,

                      )),
                  Expanded(flex:5,child: cartController.unitsList.length>1?
                  Container(
                    decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,borderRadius: BorderRadius.circular(6),
                        border: Border.all(color:Theme.of(context).primaryColor, width: 1.3)

                    ),
                    margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                    alignment: Alignment.center,
                    child:  DropdownSearch<Units>(
                      items: cartController.unitsList,
                      popupProps: PopupPropsMultiSelection.menu(
                        showSelectedItems: true,
                        itemBuilder: (BuildContext context, ca,bool isSelected){
                          return itemBuilderWidget(context,null, ca.name,null, isSelected);
                        },
                        constraints :  BoxConstraints(maxHeight: cartController.unitsList.length*size.height*0.07),
                        showSearchBox: false,
                      ),
                      onChanged: (value){
                        cartController.setUnits(value!);
                      },
                      dropdownBuilder:(context, unitsSelection){
                        return dropdownBuilderWidget(cartController.unitsList.isNotEmpty?unitsSelection!.name??"":"",size);
                      },
                      compareFn: (item, sItem) => item.name== sItem.name,
                      selectedItem: cartController.unitsValue,
                      itemAsString:(u) => "${u.name}",
                      dropdownButtonProps: const DropdownButtonProps(isVisible: true),
                      dropdownDecoratorProps:DropDownDecoratorProps(),
                    ),
                  ):
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                    alignment: Alignment.center,
                    child: ARTextField(
                        readOnly: true,
                        onChanged: (value){},
                        hintText: cartController.saleItem.unit_name.toString(),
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
            )),
        Expanded(flex: 1,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2),
              color: AppColors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 2,
                      child:ARText(title: LocaleKeys.tax_rate.tr(),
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
                        hintText: cartController.saleItem.tax.toString(),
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
            )),
        Expanded(flex: 1,
            child: Container(
              color: AppColors.white,
              padding: EdgeInsets.symmetric(vertical: 2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ARText(title: LocaleKeys.product_tax.tr(),
                              size: PSize.medium,
                              fontColor: AppColors.black,),
                            SizedBox(width: 10,),
                            ARText(title: NumberConverter.convertPriceZero(cartController.saleItem.item_tax),
                              size: PSize.medium,
                              fontColor: AppColors.black,),
                          ],),
                        SizedBox(width: 10,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ARText(title: LocaleKeys.net_unit_price.tr(),
                              size: PSize.medium,
                              fontColor: AppColors.black,),
                            SizedBox(width: 10,),
                            ARText(title: NumberConverter.convertPriceZero(cartController.saleItem.net_unit_price*cartController.saleItem.unit_quantity),
                              size: PSize.medium,
                              fontColor: AppColors.black,),
                          ],),
                      ]),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ARText(title: LocaleKeys.total.tr(),
                        size: PSize.medium,
                        fontColor: AppColors.black,),
                      SizedBox(width: 10,),
                      ARText(title: NumberConverter.convertPriceZero(cartController.saleItem.subtotal),
                        size: PSize.medium,
                        fontColor: AppColors.black,),
                    ],),

                ],
              ),
            )),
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
addProduct(BuildContext context) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogAddProducts());},
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: Duration(milliseconds: 200),
  ):showModalBottomSheet(
  shape: const RoundedRectangleBorder(
  borderRadius: BorderRadius.vertical(
  top: Radius.circular(100.0))),
  context: context,
  isScrollControlled: true,
  builder: (context) =>
  SingleChildScrollView(
  child: DialogAddProducts(),
  )
  );
}