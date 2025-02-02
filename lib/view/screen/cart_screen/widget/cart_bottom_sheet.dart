import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import '../../../widget/dialog/dailog_attention.dart';
import '../../../widget/dialog/dialog_pin_code.dart';
import 'cart_items_widget.dart';

class CartBottomSheet extends StatelessWidget {
  CartBottomSheet({Key? key}) : super(key: key);

  late AppDataController appDataController;
  late ProductsController productsController;
  late CustomerController customerController;
  late CartController cartController;
  late Size size;
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    cartController=Provider.of(context);
    productsController=Provider.of(context);
    customerController=Provider.of(context);
    appDataController=Provider.of(context);
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
              color: AppColors.blueSky,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(25),
                topLeft: Radius.circular(25),
              ),
          ),
          margin: EdgeInsets.only(top: 30),
          child:Column(
            children: [
              Expanded(flex: 15,child: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                child: cartController.saleItemsList.isNotEmpty?ListView.builder(
                    itemCount: cartController.saleItemsList.length,
                    padding: EdgeInsets.symmetric(vertical: size.height * 0.01, horizontal: size.width * 0.00),
                    itemBuilder: (context, index) {
                      return CartItemBottomSheetWidget(
                        saleItems: cartController.saleItemsList[index],
                        priceController: cartController.priceController[index],
                        quantityController: cartController.quantityController[index],
                        onChangedPrice: (value){
                          bool a=true;
                          try{
                            double.parse(value);
                          } on FormatException {
                            a=false;
                            ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                          } finally {
                            if(a){
                              cartController.setItemCartPrice(index, double.parse(value));
                              if(cartController.checkHighestPriceItem(index,appDataController)){
                                dialogHighestPriceItem(context,cartController.saleItemsList[index].subtotal,appDataController);
                              }
                            }
                          }
                        },
                        onChangedQuantity: (value){
                          bool a=true;
                          try{
                            double.parse(value);
                          } on FormatException {
                            a=false;
                            ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                          } finally {
                            if(a){
                              if(appDataController.appData.plusMinusFromCart){
                                cartController.setItemCartQuantity(index, double.parse(value));
                              if(cartController.checkHighestPriceItem(index,appDataController)){
                                dialogHighestPriceItem(context,cartController.saleItemsList[index].subtotal,appDataController);
                              }
                            }
                            }
                          }
                        },
                        increaseTap: () {
                          if (!cartController.sales.isCredit && !cartController.sales.isReturned) {
                            if(appDataController.appData.plusMinusFromCart){
                              cartController.increaseItemCartQuantity(index);
                             // paymentController.closeAllPayment(cartController);
                            }else{
                              dialogPinCode(context, false,cart: true,onTap: (){
                                cartController.increaseItemCartQuantity(index);
                             //   paymentController.closeAllPayment(cartController);
                              });
                            }
                          }
                        },
                        decreaseTap: () {
                          if (!cartController.sales.isCredit) {
                            if(appDataController.appData.plusMinusFromCart){
                              cartController.decreaseItemCartQuantity(index);
//                              paymentController.closeAllPayment(cartController);
                            }else{
                              dialogPinCode(context, false,cart: true,onTap: (){
                                cartController.decreaseItemCartQuantity(index);
//                                paymentController.closeAllPayment(cartController);
                              });
                            }
                          }
                        },
                        deleteTap: () {
                          if (!cartController.sales.isCredit) {
                            if(appDataController.appData.deleteFromCart){
                              cartController.deleteFromCart(index);
  //                            paymentController.closeAllPayment(cartController);
                            }else{
                              dialogPinCode(context, false,cart: true,onTap: (){
                                cartController.deleteFromCart(index);
    //                            paymentController.closeAllPayment(cartController);
                              });
                            }
                          }
                        },
                      );
                    }):cartController.saleItemsList.isNotEmpty?ListView.builder(
                    itemCount: cartController.saleItemsList.length,
                    padding: EdgeInsets.symmetric(vertical: size.height * 0.01, horizontal: size.width * 0.00),
                    itemBuilder: (context, index) {
                      return CartItemWidget(
                        saleItems: cartController.saleItemsList[index],
                        priceController: cartController.priceController[index],
                        quantityController: cartController.quantityController[index],
                        onChangedPrice: (value){
                          bool a=true;
                          try{
                            double.parse(value);
                          } on FormatException {
                            a=false;
                            ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                          } finally {
                            if(a){
                              cartController.setItemCartPrice(index, double.parse(value));
                              if(cartController.checkHighestPriceItem(index,appDataController)){
                                dialogHighestPriceItem(context,cartController.saleItemsList[index].subtotal,appDataController);
                              }
                            }
                          }
                        },
                        onChangedQuantity: (value){
                          bool a=true;
                          try{
                            double.parse(value);
                          } on FormatException {
                            a=false;
                            ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                          } finally {
                            if(a){
                              if(appDataController.appData.plusMinusFromCart){
                                cartController.setItemCartQuantity(index, double.parse(value));
                              if(cartController.checkHighestPriceItem(index,appDataController)){
                                dialogHighestPriceItem(context,cartController.saleItemsList[index].subtotal,appDataController);
                              }
                            }
                            }
                          }
                        },
                        increaseTap: () {
                          if (!cartController.sales.isCredit && !cartController.sales.isReturned) {
                            if(appDataController.appData.plusMinusFromCart){
                              cartController.increaseItemCartQuantity(index);
                            //  paymentController.closeAllPayment(cartController);
                            }else{
                              dialogPinCode(context, false,cart: true,onTap: (){
                                cartController.increaseItemCartQuantity(index);
                        //        paymentController.closeAllPayment(cartController);
                              });
                            }
                          }
                        },
                        decreaseTap: () {
                          if (!cartController.sales.isCredit) {
                            if(appDataController.appData.plusMinusFromCart){
                              cartController.decreaseItemCartQuantity(index);
                         //     paymentController.closeAllPayment(cartController);
                            }else{
                              dialogPinCode(context, false,cart: true,onTap: (){
                                cartController.decreaseItemCartQuantity(index);
                           //     paymentController.closeAllPayment(cartController);
                              });
                            }
                          }
                        },
                        deleteTap: () {
                          if (!cartController.sales.isCredit) {
                            if(appDataController.appData.deleteFromCart){
                              cartController.deleteFromCart(index);
                            //  paymentController.closeAllPayment(cartController);
                            }else{
                              dialogPinCode(context, false,cart: true,onTap: (){
                                cartController.deleteFromCart(index);
                          //      paymentController.closeAllPayment(cartController);
                              });
                            }
                          }
                        },
                      );
                    }):SizedBox(
                  height: double.infinity,
                  width: double.infinity,
                  child: ARText(title:LocaleKeys.cart_is_empty.tr(), size: PSize.veryVeryLarge,fontColor: AppColors.red,),
                ),
                )
              ),

              Expanded(flex: 2,child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10,),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ARText(title: LocaleKeys.total.tr(),
                      size: PSize.large,
                      maxLines: 2,
                      fontColor: AppColors.black,
                    ),
                    ARText(title: "${NumberConverter.convertPriceZero(cartController.sales.grand_total)}",
                      size: PSize.large,
                      maxLines: 2,
                      fontColor: AppColors.black,
                    ),
                  ],),)),


              Expanded(flex: 3,child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 3,child:InkWell(
                    onTap: ()async{
                      if(cartController.saleItemsList.isNotEmpty){
                //        await paymentController.fastCashPaymentSales(cartController,appDataController);
              //          await invoiceController.setInvoiceDataForPrint(appDataController: appDataController,cartController: cartController,paymentController: paymentController);
                   //     paymentController.restData();
                        cartController.restData();
                      }else{
                        ToastWidget.getToastModel(LocaleKeys.cart_is_empty.tr(), context);
                      }
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                          color: AppColors.greenColor,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(25),
                            topLeft: Radius.circular(25),
                          )
                      ),
                      height: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      margin: EdgeInsets.symmetric(horizontal: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ARText(title: LocaleKeys.Quick_Cash.tr(),
                            size: PSize.medium,
                            maxLines: 2,
                            fontColor: AppColors.white,
                          ),
                          Icon(Icons.arrow_forward,
                            color: AppColors.white,
                            size: 25,)
                        ],
                      ),
                    ),)),
                  Expanded(flex: 3,child:InkWell(
                    onTap: () async{
                      if(cartController.saleItemsList.isNotEmpty){

                      }else{
                        ToastWidget.getToastModel(LocaleKeys.cart_is_empty.tr(), context);
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.red1,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(25),
                            topLeft: Radius.circular(25),
                          )
                      ),
                      height: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 5),
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ARText(title: LocaleKeys.Quick_Visa.tr(),
                            size: PSize.medium,
                            maxLines: 2,
                            fontColor: AppColors.white,
                          ),
                          Icon(Icons.arrow_forward,
                            color: AppColors.white,
                            size: 25,)
                        ],
                      ),
                    ),)),
                ],
              ))
            ],
          ),
        ),
        Positioned(
            top: 0,
            width: size.width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 65,
                  width: 65,
                  child: Stack(
                    children: [
                      Container(
                        height: double.infinity,
                        width: double.infinity,
                        decoration:BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: Theme.of(context).primaryColor,width: 3),
                          color:  Colors.white,
                        ),
                        child: Icon(Icons.shopping_cart,color: Theme.of(context).primaryColor,size: 25,),
                      ),
                      Positioned(
                          child:cartController.saleItemsList.length==0?Container():Container(
                            decoration:  BoxDecoration(shape:BoxShape.circle,color:Theme.of(context).primaryColor),
                            padding: EdgeInsets.all(size.width*0.015),
                            child: ARText(title:cartController.saleItemsList.length.toString(), size: PSize.small,fontColor:AppColors.white),
                          ) )
                    ],
                  ),
                )
              ],
            )),
      ],
    );
  }
}
