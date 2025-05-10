import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/controller/invoice_print_controller/invoice_print_controller.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:go_router/go_router.dart';

import '../../../model/database/database_model/orders.dart';
import '../../../root/root_management.dart';
import '../../screen/sync_screen/my_progress.dart';
import '../shared_components/done_pay_pop.dart';




  Widget dialogAttention(BuildContext context,textAttention,onPressedOk,onPressedCancel,{bool nullTap=false,bool okTap=false}) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation= MediaQuery.of(context).orientation == Orientation.landscape;
    return SizedBox(
        width: isOrientation?size.width*0.45:size.height*0.6,
        height: isOrientation?size.height*0.4:size.height*0.4,
        child:Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor2,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      )
                  ),
                  width: double.infinity,
                  child: ARText(title: LocaleKeys.attention.tr(),
                    size: PSize.medium,
                    fontColor: AppColors.white,
                  ),
                )),
            Expanded(flex: 3,
                child: Container(
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: nullTap?BorderRadius.only(
                          bottomLeft: Radius.circular(25),
                          bottomRight: Radius.circular(25),
                        ):BorderRadius.circular(0)
                    ),
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                  alignment: Alignment.center,
                  child: ARText(title: textAttention.toString(),maxLines: 10,size: PSize.medium,fontColor: AppColors.black,))
            ),
            nullTap?Container():Expanded(flex: 1,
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
                    mainAxisAlignment: okTap?MainAxisAlignment.center:MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: onPressedOk,
                        child: Container(
                          color: AppColors.purpleColor2,
                          width: okTap?isOrientation?size.width/3:size.width/1.5:isOrientation?size.width/6:size.width/3,
                          alignment: Alignment.center,
                          child: ARText(title:LocaleKeys.ok.tr(), size: PSize.medium,),
                        ),
                      ),
                      okTap?Container():InkWell(
                        onTap: onPressedCancel,
                        child: Container(
                          width: isOrientation?size.width/6:size.width/3,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              border: Border.all(color: AppColors.purpleColor1,width: 2)
                          ),
                          child: ARText(title:LocaleKeys.cancel.tr(), size: PSize.medium,fontColor: AppColors.purpleColor1,),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ));
  }
dialogAddOrder(context,OrderController orderController,CartController cartController,
    AppDataController appDataController,ServerSocket serverSocket){
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          elevation:0,
          backgroundColor: Theme.of(context).cardColor,
          child: dialogAttention(context,LocaleKeys.sure_suspend_order.tr(),
                  ()async{
              },(){
                Navigator.pop(context);
              }));},
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration:const Duration(milliseconds: 500),
  );
}
deleteOrder(context,OrderController orderController,Sales sales){
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          elevation:0,
          backgroundColor: Theme.of(context).cardColor,
          child: dialogAttention(context,LocaleKeys.you_sure_delete_request.tr(),
                  ()async{
                    orderController.deleteOrder(sales);
                    Navigator.pop(context);
                },(){
                Navigator.pop(context);
              }));},
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration:const Duration(milliseconds: 500),
  );
}

dialogUpdateOrder(context,OrderController orderController,CartController cartController,
    AppDataController appDataController,ServerSocket serverSocket,InvoicePrintController invoicePrintController,{bool printInvoice=false}){
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          elevation:0,
          backgroundColor: Theme.of(context).cardColor,
          child: dialogAttention(context,LocaleKeys.Confirm_changes_the_request.tr(),
                  ()async {
                    if (await NetworkCheckerImplement().getLocalIPAddress() !=
                        '') {
                      loadingDialog();
                      //orderController.setOrderStatus(cartController,printInvoice?2:1);
                      bool addNewOrder=await orderController.addOrder(
                          appDataController, cartController, context,
                          order: true,
                          orderUpdate: true);
                      if (addNewOrder) {
                        if (appDataController.connectCashier.type == 1) {
                          await serverSocket.sendOrderToServer(
                              appDataController,
                              orderController.orderData.orders!).then((
                              onValue) {
                            if (onValue == 1) {
                              doneDialogPop();
                            } else if (onValue == 3) {
                              ToastWidget.getToastModel(
                                  "يرجئ اضافة اعدادات الكاشير", context);
                            } else {
                              doneDialogPop(type: 2);
                            }
                          });
                        }
                        else {
                          closeLoadingDialog();
                          doneDialogPop();
                        }
                        if (printInvoice) {
                          await invoicePrintController.setInvoiceDataForPrint(
                            sales: cartController.sales,
                            invoiceItems: cartController.orderItemsList,
                          );
                          cartController.restData();
                          context.go('/PrintScreen');
                        } else {
                          cartController.restData();
                          context.go("/MenuScreen");
                        }
                      } else {
                        closeLoadingDialog();
                        ToastWidget.getToastModel(
                            "هناك مشكلة في ارسال البيانات للسرفر", context);
                      }
                    } else {
                      ToastWidget.getToastModel(
                          LocaleKeys.wifi_wrong.tr(), context);
                    }
                  },(){
                Navigator.pop(context);
              }));},
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration:const Duration(milliseconds: 500),
  );
}
dialogLogout(context,AppDataController appDataController){
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          elevation:0,
          backgroundColor: Theme.of(context).cardColor,
          child: dialogAttention(context,LocaleKeys.want_log_out.tr(),
                  ()async{
                appDataController.setLogin(false);
                Navigator.pop(context);
                context.go("/LoginScreen");
              },(){
                Navigator.pop(context);
              }));},
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration:const Duration(milliseconds: 500),
  );
}
dialogUpdateVersion(context,AppDataController appDataController) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          elevation: 0,
          backgroundColor: Theme
              .of(context)
              .cardColor,
          child: dialogAttention(context, "يتوفر تحديث جديد الرجاء تحديث الاصدار"
              " \nالاصدار الحالي  ${appDataController.appVersion}"
              " \nاصدار التطبيق ${appDataController.specificVersions}",
                  () async {

                  }, () {
                Navigator.pop(context);
              }));
    },
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}
dialogSubscriptionExpiration(context,AppDataController appDataController) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
          elevation: 0,
          backgroundColor: Theme
              .of(context)
              .cardColor,
          child: WillPopScope(
              onWillPop: ()async {
                SystemNavigator.pop();
                return true;
              },
              child:dialogAttention(context, "انتهت صلاحية الاشتراك لمتابعة"
                  " استخدام التطبيق يرجى تجديد الاشتراك الآن"
                  " \nتاريخ الانتهاء ${appDataController.effectiveEndDate}"
                  " \nالتاريخ الحالي ${appDataController.currentDate}",
                      () async {

                  }, () {

                  },nullTap: true)));
    },
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}
dialogCloseSystem(context) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
          elevation: 0,
          backgroundColor: Theme
              .of(context)
              .cardColor,
          child: WillPopScope(
              onWillPop: ()async {
                SystemNavigator.pop();
                return true;
              },
              child:dialogAttention(context, LocaleKeys.Your_account_closed.tr(),
                      () async {

                  }, () {

                  },nullTap: true)));
    },
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}
dialogCloseSynchronization(context) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          elevation: 0,
          backgroundColor: Theme
              .of(context)
              .cardColor,
          child: dialogAttention(context, "يرجئ مزامنة بيانتك",
                  () async {
                    Navigator.pop(context);
              }, () {
            Navigator.pop(context);
              },okTap: true));
    },
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}

dialogAlertSubscriptionExpiration(context,AppDataController appDataController) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          elevation: 0,
          backgroundColor: Theme
              .of(context)
              .cardColor,
          child: dialogAttention(context, "متبقي ${appDataController.daysEndDate} يوم لانتهاء اشتراكك يرجئ تجديد اشتراكك قبل انتهاء تاريخ الاشتراك",
                  () async {
                    Navigator.pop(context);
              }, () {
            Navigator.pop(context);
              },okTap: true));
    },
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}

dialogHighestPriceItem(context,price,AppDataController appDataController) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
          elevation: 0,
          backgroundColor: Theme
              .of(context)
              .cardColor,
          child: dialogAttention(context,LocaleKeys.The_price_item.tr()+"$price"+LocaleKeys.item_greater_specified_price.tr(),
                  () async {
                    appDataController.setHighestPrice(type: 1,value: double.parse(price.toString()));
                    Navigator.pop(context);
              }, () {
             Navigator.pop(context);
              },
          )
      );
    },
    animationType: DialogTransitionType.scaleRotate,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}
