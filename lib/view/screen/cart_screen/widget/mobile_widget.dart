import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/controller/invoice_print_controller/invoice_print_controller.dart';
import '../../../../model/database/database_model/companies.dart';
import '../../../../root/root_management.dart';
import '../../../widget/dialog/dailog_attention.dart';
import '../../../widget/dialog/dialog_discount.dart';
import '../../../widget/dialog/dialog_note.dart';
import '../../../widget/dialog/dialog_pin_code.dart';
import '../../../widget/dialog/dialog_shipping.dart';
import '../../../widget/shared_components/done_pay_pop.dart';
import '../../sync_screen/my_progress.dart';
import 'cart_items_widget.dart';

class MobileCartWidget extends StatelessWidget {
  MobileCartWidget({Key? key}) : super(key: key);

  late AppDataController appDataController;
  late OrderController orderController;
  late ProductsController productsController;
  late CustomerController customerController;
  late CartController cartController;
  late InvoicePrintController invoicePrintController;
  late ServerSocket serverSocket;
  late SqlServerController sqlServerController;
  late Size size;
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    cartController=Provider.of(context);
    serverSocket=Provider.of(context);
    productsController=Provider.of(context);
    customerController=Provider.of(context);
    appDataController=Provider.of(context);
    orderController=Provider.of(context);
    sqlServerController=Provider.of(context);
    invoicePrintController=Provider.of(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: customAooBare(context:context,title:LocaleKeys.cart.tr(),onTap:()async{
        context.go("/MenuScreen/CategoriesScreen");
        }),
      body:Column(
        children: [
          Expanded(flex:1,child:Row(
            children: [
              Expanded(flex:3,child:
              ARTitleWithList<Companies>(
                title: LocaleKeys.customers.tr(),
                items: customerController.customerList,
                color: AppColors.white,
                selectedItem: cartController.customerValue,
                width: size.width/1.8,
                height: size.height,
                compareFn: (item, sItem) => item.company == sItem.company,
                itemAsString:(u) => "${u.company}",
                onChanged:(value){
                  cartController.setCustomer(value!);
                },
                maxHeight:  size.height*0.3,
                dropdownValue:(context, unitsSelection){
                  return dropdownBuilder(context,unitsSelection!.company??"اختر عميل");
                },
                itemBuilder: (BuildContext context, ca,bool isSelected){
                  return itemBuilderWidget(context, null,ca.company,null,isSelected);
                },
                horizontal: true,
              ),),
              Expanded(flex:1,child:
              InkWell(
                onTap: () async {
                  dialogNote(context);
                },
                child: Container(
                  width:size.width,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor1,
                      borderRadius: BorderRadius.circular(25)
                  ),
                  child: ARText(title:LocaleKeys.note.tr(), size: PSize.medium,fontColor: AppColors.white,),
                ),
              )),
            ],
          )),
          Expanded(flex: 5,child: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
            child: cartController.saleItemsList.isNotEmpty?ListView.builder(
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
                }else{
                  dialogPinCode(context, false,cart: true,onTap: (){
                    cartController.increaseItemCartQuantity(index);
                  });
                }
              }
            },
            decreaseTap: () {
              if (!cartController.sales.isCredit) {
                if(appDataController.appData.plusMinusFromCart){
                  cartController.decreaseItemCartQuantity(index);
                }else{
                  dialogPinCode(context, false,cart: true,onTap: (){
                    cartController.decreaseItemCartQuantity(index);
                    });
                }
              }
            },
            deleteTap: () {
              if (!cartController.sales.isCredit) {
                if(appDataController.appData.deleteFromCart){
                  cartController.deleteFromCart(index);
                }else{
                  dialogPinCode(context, false,cart: true,onTap: (){
                    cartController.deleteFromCart(index);
                    });
                }
              }
            },
          );
        }):SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: ARText(title:LocaleKeys.cart_is_empty.tr(), size: PSize.veryVeryLarge,fontColor: AppColors.red,),
            ),)),

          appDataController.hideTable?Container():
          Expanded(flex: 1,child:Container(
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(15)
            ),
            margin: EdgeInsets.symmetric(horizontal: 10),
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(flex: 5,child: ARText(title: 'رقم الطاولة :',
                  fontColor: AppColors.grey1,size: PSize.large,
                  mainAxisAlignment: MainAxisAlignment.start,
                )),

                Expanded(flex: 2,child: cartController.sales.table_id!=null? ARText(title: cartController.sales.table_no.toString(),
                  fontColor: AppColors.grey1,size: PSize.large,):InkWell(
                  onTap: (){
                    context.go("/MenuScreen/TableScreen",extra:Sample(fromCart:true));
                  },
                  child:Container(
                    decoration: BoxDecoration(
                      color:AppColors.purpleColor3 ,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    height: size.height,
                    child: ARText(title: 'اختيار طاولة',
                      fontColor: AppColors.white,size: PSize.large,),
                  ),
                )),
              ],
            ),
          ),),
          Expanded(flex: 3,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: (){
                      cartController.restData();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.red1,
                          borderRadius: BorderRadius.circular(15)
                      ),
                      padding: EdgeInsets.symmetric(horizontal:10,vertical:3),
                      margin: EdgeInsets.symmetric(vertical:2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ARText(title: "الحذف من السلة",
                            size: PSize.large,
                            maxLines: 2,
                            fontColor: AppColors.white,
                          ),
                          Icon(Icons.delete_forever_outlined,
                            color: AppColors.white,
                            size: 35,),
                        ],
                      ),
                    ),
                  ),
                  rowCartItem(LocaleKeys.total_before_tax.tr(),NumberConverter.convertPriceZero(cartController.sales.total),borderType: 1),
                  rowCartItem(LocaleKeys.tax.tr(),NumberConverter.convertPriceZero(cartController.sales.total_tax)),
                  rowCartItem(LocaleKeys.total.tr(),NumberConverter.convertPriceZero(cartController.sales.grand_total),total: true,borderType: 2),

                ],
              ),
            )),
          Expanded(flex: 1,child: Row(
            children: [
              Expanded(flex: 1,child: InkWell(
                onTap: () async {
                  if (cartController.saleItemsList.isNotEmpty) {
                    loadingDialog();
                    if(appDataController.connectCashier.type==2&&await sqlServerController.getConnect(appDataController)){
                      await addNewOrder(context);
                    }else if(appDataController.connectCashier.type==1){
                      await addNewOrder(context);
                    }else{
                      closeLoadingDialog();
                      ToastWidget.getToastModel('الرجاء الارتباط بالسرفر', context);
                    }
                  } else {
                    ToastWidget.getToastModel(LocaleKeys.cart_is_empty.tr(), context);
                  }
                },
                child: Container(
                  width:size.width,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor1,
                      borderRadius: BorderRadius.circular(25)
                  ),
                  child: ARText(title:"اضافة الطلب", size: PSize.medium,fontColor: AppColors.white,),
                ),
              )),
              invoicePrintController.secondPrintersList.isEmpty&&invoicePrintController.allSecondPrintersList.isEmpty?
              Container():Expanded(flex: 1,child: InkWell(
                onTap: () async {
                  if (cartController.saleItemsList.isNotEmpty) {
                     loadingDialog();
                    if(appDataController.connectCashier.type==2&&await sqlServerController.getConnect(appDataController)){
                      await addNewOrder(context,printInvoice: true);
                    }else if(appDataController.connectCashier.type==1){
                      await addNewOrder(context,printInvoice: true);
                    }else{
                      closeLoadingDialog();
                      ToastWidget.getToastModel('الرجاء الارتباط بالسرفر', context);
                    }
                  } else {
                    ToastWidget.getToastModel(LocaleKeys.cart_is_empty.tr(), context);
                  }
                },
                child: Container(
                  width:size.width,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor1,
                      borderRadius: BorderRadius.circular(25)
                  ),
                  child: ARText(title:"اضافة الطلب وارسال للمطبخ",
                    size: PSize.medium,fontColor: AppColors.white,maxLines: 2,),
                ),
              )),

                  cartController.sales.orderEdit?
              Expanded(flex: 1,child: InkWell(
                onTap: () async {
                  context.go("/MenuScreen/CategoriesScreen");
                },
                child: Container(
                  width:size.width,
                  margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor1,
                      borderRadius: BorderRadius.circular(25)
                  ),
                  child: ARText(title:LocaleKeys.add_product.tr(), size: PSize.medium,fontColor: AppColors.white,),
                ),
              )):Container(),
            ],
          ),)
        ],
      ),
    );
  }

  rowCartItem(title,title2,{GestureTapCallback? onTap,IconData? icons,bool
  total=false,Widget? child,int borderType=0}){
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: borderType==1?BorderRadius.only(
          topRight: Radius.circular(15),
          topLeft: Radius.circular(15),
        ):borderType==2?BorderRadius.only(
          bottomRight: Radius.circular(15),
          bottomLeft: Radius.circular(15),
        ):BorderRadius.zero
      ),
      padding: EdgeInsets.symmetric(horizontal:10,vertical:!total&&icons!=null?2:3),
      margin: EdgeInsets.symmetric(vertical:1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          icons!=null?Row(children: [
            Icon(icons,
              color: AppColors.grey1,
              size: 25,),
            Padding(padding: EdgeInsets.symmetric(horizontal: 5),
            child: ARText(title: title,
              size: PSize.medium,
              maxLines: 2,
              fontColor: AppColors.grey1,
            ),)

          ],):ARText(title: title,
            size: !total?PSize.medium:PSize.large,
            maxLines: 2,
            fontColor: !total?AppColors.grey1:AppColors.black,
          ),
          onTap!=null?Row(
            children: [
              InkWell(
                onTap:onTap,
                child: Icon(Icons.edit,
                  color: AppColors.grey1,
                  size: 20,),
              ),
              SizedBox(width: 4,),
              ARText(title: "${title2}",
                size: PSize.medium,
                maxLines: 2,
                fontColor: AppColors.grey1,
              ),
            ],
          ):child??ARText(title: "${title2}",
            size: !total?PSize.medium:PSize.large,
            maxLines: 2,
            fontColor: !total?AppColors.grey1:AppColors.black,
          ),
        ],
      ),);
  }

  Future<void> addNewOrder(BuildContext context,{bool printInvoice=false})async {
    if(await NetworkCheckerImplement().getLocalIPAddress()!=''){
      print("${NetworkCheckerImplement().getLocalIPAddress()} sqlConnection.isConnected");
      if (cartController.sales.reference_no != 0 && cartController.sales.reference_no != null) {
      closeLoadingDialog();
      dialogUpdateOrder(context, orderController, cartController, appDataController, serverSocket,invoicePrintController,printInvoice:printInvoice);
    } else {
      bool addNewOrder=await orderController.addOrder(appDataController,
          cartController,context,order: true);
      if(addNewOrder){
        if(appDataController.connectCashier.type==1){
          await serverSocket.sendOrderToServer(appDataController,
              orderController.orderData.orders!).then((onValue){
            closeLoadingDialog();
            if(onValue==1){
              doneDialogPop();
            }else if(onValue==3){
              ToastWidget.getToastModel("يرجئ اضافة اعدادات الكاشير", context);
            }else{
              doneDialogPop(type: 2);
            }
          });
        }
        else{
          closeLoadingDialog();
          doneDialogPop();
        }
        if(printInvoice){
          await invoicePrintController.setInvoiceDataForPrint(
            sales: cartController.sales,
            invoiceItems: cartController.saleItemsList,
          );
          cartController.restData();
          context.go('/PrintScreen');
        }else{
          cartController.restData();
          context.go("/MenuScreen");
        }
      }else{
        closeLoadingDialog();
        ToastWidget.getToastModel("هناك مشكلة في ارسال البيانات للسرفر", context);
      }
    }
    }else{
      ToastWidget.getToastModel(LocaleKeys.wifi_wrong.tr(), context);
    }
  }

}

