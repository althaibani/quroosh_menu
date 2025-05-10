import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';
import '../../../../responsive_layout.dart';


class DialogAddProductsVariants extends StatefulWidget {
  const DialogAddProductsVariants({Key? key});

  @override
  dialogAddProductsVariants createState() => dialogAddProductsVariants();
}

class dialogAddProductsVariants extends State<DialogAddProductsVariants> {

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
      height: size.height*0.45,
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
          Expanded(flex: 3,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    )
                ),
                padding: EdgeInsets.symmetric(vertical: size.height*0.08),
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
                                await cartController.setProductVariantsPrice();
                                await cartController.addItemCart(appDataController);
                                Navigator.pop(context);
                              },
                              child:
                              Container(
                                  height: size.height*0.05,
                                  width: size.width*0.1,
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
              ))
        ],
      ),
    ); }
  Widget mobileBody() {
    return SizedBox(
      height: size.height*0.4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
          Expanded(flex: 3,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    )
                ),
                padding: EdgeInsets.symmetric(vertical: size.height*0.08),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(flex: 1,
                        child:ARText(title: LocaleKeys.product_variants.tr(),
                          size: PSize.medium,
                          fontColor: AppColors.black,

                        )),
                    Expanded(flex:4,child: ListView.builder(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        scrollDirection: Axis.horizontal,
                        itemCount: cartController.productVariantsList.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                              onTap: ()async{
                                await cartController.setProductVariants(cartController.productVariantsList[index]);
                                await cartController.setProductVariantsPrice();
                                await cartController.addItemCart(appDataController);
                                Navigator.pop(context);

                              },
                              child:
                              Container(
                                  alignment: Alignment.center,
                                  padding: EdgeInsets.all(15),
                                  margin: EdgeInsets.all(5),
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
              ))
        ],
      ),
    ); }
  }


addProductVariants(BuildContext context) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogAddProductsVariants());},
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
            child: DialogAddProductsVariants(),
          )
  );
}