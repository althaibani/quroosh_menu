import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../model/database/database_model/sale_items.dart';

class CartItemWidget extends StatelessWidget {
  final SaleItems saleItems;
  final TextEditingController priceController;
  final TextEditingController quantityController;
  final ValueChanged<String>? onChangedPrice;
  final ValueChanged<String>? onChangedQuantity;
  final GestureTapCallback? increaseTap;
  final GestureTapCallback? decreaseTap;
  final GestureTapCallback? deleteTap;

  const CartItemWidget({Key? key,
    required this.saleItems,
    required this.quantityController,
    required this.priceController,
    required this.onChangedQuantity,
    required this.onChangedPrice,
    required this.decreaseTap,
    required this.deleteTap,
    required this.increaseTap,
  })
      : super(
    key: key,
  );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    AppDataController appDataController=Provider.of(context);
    CartController cartController=Provider.of(context);
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        elevation: 3,
        child:
        Stack(
          children: [
            Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),

                ),
                padding: EdgeInsets.symmetric(vertical: size.height * 0.0,
                    horizontal: size.width * 0.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 4,
                        child: productsImageWidget(width: size.width,height: isOrientation?size.height * 0.15:size.height * 0.12,imageType: 3,fit: BoxFit.fitHeight,
                          radius: 25,image: saleItems.image??"",type: 2,)),
                    Expanded(flex: 6, child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: context.locale.toString()=="ar_EG"?CrossAxisAlignment.start:CrossAxisAlignment.end,
                      children: [
                        ARText(title: "${saleItems.product_name??""} ${saleItems.second_name??""}  ${saleItems.variants_name??""}",
                          size: isOrientation?PSize.large:PSize.medium,
                          maxLines: 2,
                          fontColor: AppColors.black,
                        ),
                        Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                          child: ARText(title: "${appDataController.appData.defaultCurrency} ${NumberConverter.convertPriceZero(saleItems.subtotal)}",
                            size: isOrientation?PSize.large:PSize.medium,
                            fontColor: AppColors.blackPrint,
                          ),
                            ),
                      ],
                    )),
                    Expanded(flex:4,child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: size.width,
                          height: isOrientation?size.height*0.04:size.width*0.07,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              InkWell(
                                onTap:increaseTap,
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 2),
                                  height: isOrientation?35:30,
                                  width: isOrientation?35:30,
                                  decoration: BoxDecoration(
                                    color: AppColors.purpleColor2.withOpacity(0.6),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    Icons.add,
                                    color: AppColors.whiteApp,
                                    size: 25,
                                  ),
                                ),
                              ),
                              Expanded(child: Container(

                                alignment: Alignment.center,
                                child: ARTextField(
                                  controller: quantityController,
                                  onChanged: onChangedQuantity,
                                  textSize: PSize.medium,
                                  textInputType: TextInputType.number,
                                  readOnly: cartController.sales.isCredit || cartController.sales.isReturned
                                      ? true : false,
                                  inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                                  hintText: NumberConverter.convertPriceZero(saleItems.unit_quantity),
                                  contentPadding: EdgeInsets.all(0),
                                  textAlign: TextAlign.center,
                                  enabledInputBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.transparent),
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                  focuseInputBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: Colors.transparent),
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                ),)),
                              InkWell(
                                onTap:decreaseTap,
                                child: Container(
                                  height: isOrientation?35:30,
                                  width: isOrientation?35:30,
                                  padding: EdgeInsets.symmetric(horizontal: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.purpleColor2.withOpacity(0.6),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    Icons.remove_outlined,
                                    color: AppColors.whiteApp,
                                    size: 25,
                                  ),
                                ),
                              ),

                            ],
                          ),
                        ),
                      ],
                    )),
                  ],
                )
            ),
            context.locale.toString()=="ar_EG"?Positioned(
                top: 5,
                left: 8,
                child: InkWell(
                  onTap: deleteTap,
                  child: Icon(
                    Icons.delete_forever,
                    color: AppColors.redN3,
                    size:  30 ,
                  ),
                )):Positioned(
                top: 5,
                right: 8,
                child: InkWell(
                  onTap: deleteTap,
                  child: Icon(
                    Icons.delete_forever,
                    color: AppColors.redN3,
                    size:  30 ,
                  ),
                ))
          ],
        ));
  }
}


class CartItemBottomSheetWidget extends StatelessWidget {
  final SaleItems saleItems;
  final TextEditingController priceController;
  final TextEditingController quantityController;
  final ValueChanged<String>? onChangedPrice;
  final ValueChanged<String>? onChangedQuantity;
  final GestureTapCallback? increaseTap;
  final GestureTapCallback? decreaseTap;
  final GestureTapCallback? deleteTap;

  const CartItemBottomSheetWidget({Key? key,
    required this.saleItems,
    required this.quantityController,
    required this.priceController,
    required this.onChangedQuantity,
    required this.onChangedPrice,
    required this.decreaseTap,
    required this.deleteTap,
    required this.increaseTap,
  })
      : super(
    key: key,
  );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    AppDataController appDataController=Provider.of(context);
    CartController cartController=Provider.of(context);
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return InkWell(
        child: Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            elevation: 3,
            child:
            Stack(
              children: [
                Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),

                    ),
                    padding: EdgeInsets.symmetric(
                        vertical: size.height * 0.014,
                        horizontal: size.width * 0.01),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(flex: 10, child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: context.locale.toString()=="ar_EG"?CrossAxisAlignment.start:CrossAxisAlignment.end,
                          children: [
                            ARText(title: "${saleItems.product_name??""} ${saleItems.second_name??""}  ${saleItems.variants_name??""}",
                              size: PSize.medium,
                              maxLines: 2,
                              fontColor: AppColors.black,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                                  child: ARText(title: "${saleItems.unit_name??""} ",
                                    size: PSize.medium,
                                    maxLines: 2,
                                    fontColor: AppColors.red,
                                  ),),
                                Row(
                                  children: [
                                    InkWell(
                                        onTap:increaseTap,
                                        child: const Icon(
                                          Icons.add_circle_outline_rounded,
                                          color: AppColors.purpleColor,
                                          size: 30,
                                        )
                                    ),

                                    Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                                      child:ARText(title: "${saleItems.unit_quantity??""} ",
                                      size: PSize.medium,
                                      maxLines: 2,
                                      fontColor: AppColors.black,
                                    )),
                                    InkWell(
                                        onTap:decreaseTap,
                                        child: const Icon(
                                          Icons.remove_circle_outline_outlined,
                                          color: AppColors.red,
                                          size: 30,
                                        )
                                    )

                                  ],
                                )
                              ],
                            ),
                            Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                              child: ARText(title: "${NumberConverter.convertPriceZero(saleItems.subtotal)}",
                                size: PSize.medium,
                                maxLines: 2,
                                fontColor: AppColors.black,
                              ),),

                          ],
                        )),
                        Expanded(flex: 4,
                            child: productsImageWidget(width: size.width,
                              height: size.height * 0.12,
                              radius: 0,
                              image: saleItems.image,)),

                      ],
                    )
                ),
                context.locale.toString()=="ar_EG"?Positioned(
                    top: 5,
                    left: 8,
                    child: InkWell(
                      onTap: deleteTap,
                      child: Icon(
                        Icons.delete,
                        color: Colors.red,
                        size:  30 ,
                      ),
                    )):Positioned(
                    top: 5,
                    right: 8,
                    child: InkWell(
                      onTap: deleteTap,
                      child: Icon(
                        Icons.delete,
                        color: Colors.red,
                        size:  30 ,
                      ),
                    ))
              ],
            )));
  }
}
