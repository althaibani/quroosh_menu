

import 'package:quroosh_menu/model/database/database_model/expenses.dart';
import 'package:quroosh_menu/view/screen/menu_screen/menu_screen.dart';
import 'package:quroosh_menu/view/screen/settings_screen/setting_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../controller/helper/responsive_helper.dart';
import '../../../model/database/database_model/server_message_data.dart';
import '../../screen/sync_screen/my_progress.dart';
import 'custom_texts.dart';



PreferredSizeWidget customAooBare({required BuildContext context,
  required GestureTapCallback onTap , Widget?child,
  double toolbarHeight=45,
  Widget?childAdd,
  required String title,bool hideIcon=false}) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  Size size = MediaQuery.of(context).size;
  AppDataController appDataController=Provider.of(context);
  double sizeButtons=isOrientation?size.width * 0.05:size.width * 0.09;
    return AppBar(
      elevation: 2,
      centerTitle: true,
      backgroundColor: AppColors.whiteApp,
      shadowColor: AppColors.whiteApp,
      surfaceTintColor: AppColors.whiteApp,
      flexibleSpace: SizedBox(
        width: size.width,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            child??Container(),
            hideIcon?Container():Expanded(flex: 3,child:Row(
              children: [
                InkWell(
                  onTap: onTap,
                  child: Container(
                      height:sizeButtons,
                      width:sizeButtons,
                      margin: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                      decoration: BoxDecoration(
                          color: AppColors.secondlyColor,
                          borderRadius: BorderRadius.circular(100)
                      ),
                      alignment: Alignment.center,
                      child: Icon(Icons.arrow_back,
                        color: AppColors.white,
                        size: 30,
                      )
                  ),
                )
              ],
            )),
            Expanded(flex: 2,child:Container(
              margin: EdgeInsets.symmetric(vertical: 10,horizontal: hideIcon?15:0),
              alignment: hideIcon?context.locale.toString()=="ar_EG"?Alignment.bottomRight:Alignment.bottomLeft:Alignment.bottomCenter,
              child: ARText(title: title,
                  size: PSize.veryLarge,
                mainAxisAlignment:MainAxisAlignment.start,
                textAlign:TextAlign.start,
                  fontColor: AppColors.purpleColor,

              ),)),
            Expanded(flex: 3,child: Padding(
              padding: EdgeInsets.only(bottom: isOrientation?5:5),
              child: childAdd??appBarButtons(context: context),
            ),
            )
          ],
        ),
      ),
      leading: Container(),
      scrolledUnderElevation: 5,
      toolbarHeight: isOrientation?toolbarHeight:64, // Adjust the height as needed
    );
  }

appBarButtons({required BuildContext context,
  CrossAxisAlignment crossAxisAlignment=CrossAxisAlignment.end,
  MainAxisAlignment mainAxisAlignment=MainAxisAlignment.end}){
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  AppDataController appDataController=Provider.of(context);
  OrderController orderController=Provider.of(context);
  Size size = MediaQuery.of(context).size;
  double sizeButtons=isOrientation?size.width * 0.045:size.width * 0.085;
  double sizeIcons=isOrientation?30:25;
//  print("${orderController.notificationList.first.toMap()} notificationList");
  return Row(
    crossAxisAlignment: crossAxisAlignment,
    mainAxisAlignment: mainAxisAlignment,
    children: [
      InkWell(
          onTap: ()async{
            try{
              GlobalKey  dialogKey = GlobalKey();
              showProgress3(context,dialogKey);
              UpdateDataController update=UpdateDataController();
              await update.updateSynchronizationData(appDataController,context).then((value) {
                if(value==1){
                  ToastWidget.getToastModel(LocaleKeys.Synced.tr(), context);
                }else if(value==3){
                  ToastWidget.getToastModel(LocaleKeys.wifi_wrong.tr(), context);
                }else if(value==2){
                  ToastWidget.getToastModel(LocaleKeys.Please_synchronization_problem.tr(), context);
                }
                if (dialogKey.currentState != null) {
                  Navigator.pop(dialogKey.currentContext!);
                }
              });
              await appDataController.loginUser(appDataController.appData.userId);
            }catch(e){
              ToastWidget.getToastModel(e.toString(), context);
              throw Exception('${e.toString()}');
            }
          },
          child:Container(
            height: sizeButtons,
            width: sizeButtons,
            decoration: BoxDecoration(
                color: AppColors.purpleColor1,
                borderRadius: BorderRadius.circular(100)
            ),
            child: Icon(
              Icons.sync,
              color: AppColors.white,
              size: sizeIcons,
            ),
          )),
      SizedBox(width: 2,),
      InkWell(
          onTap: (){
            context.go("/MenuScreen/SettingScreen");
          },
          child:Container(
            height: sizeButtons,
            width: sizeButtons,
            decoration: BoxDecoration(
                color: AppColors.purpleColor1,
                borderRadius: BorderRadius.circular(100)
            ),
            child: Icon(
              Icons.settings,
              color: AppColors.white,
              size: sizeIcons,
            ),
          )),
      SizedBox(width: 2,),
      InkWell(
        onTap: (){
          if(context.locale.toString()=="ar_EG"){
            appDataController.setLanguage(context,appDataController.languageList[1]);
          }else{
            appDataController.setLanguage(context,appDataController.languageList[0]);
          }
        },
        child:Container(
          height: sizeButtons,
          width: sizeButtons,
          decoration: BoxDecoration(
              color: AppColors.purpleColor1,
              borderRadius: BorderRadius.circular(100)
          ),
          child: ARText(title: context.locale.toString()=="ar_EG"?"EN":"AR",
            fontColor: AppColors.white,
            size: PSize.large,),
        ),
      ),
      SizedBox(width: 2,),
      PopupMenuButton(
        padding: EdgeInsets.zero,
        color: AppColors.white,
        elevation: 0,
        iconSize: 0,
        surfaceTintColor: AppColors.white,
          child:Stack(
        children: [
          InkWell(
              onTap: orderController.notificationList.isEmpty?(){
                context.go('/MenuScreen/OrderScreen');
              }:null,
              child:Container(
                height: sizeButtons,
                width: sizeButtons,
                decoration: BoxDecoration(
                    color: AppColors.purpleColor1,
                    borderRadius: BorderRadius.circular(100)
                ),
                child: Icon(
                  Icons.notifications_active_outlined,
                  color: AppColors.white,
                  size: sizeIcons,
                ),
              )
          ),
          Positioned(
              top: 0,
              left: 0,
              child:orderController.notification==0?Container():
              Container(
                decoration:  BoxDecoration(shape:BoxShape.circle,
                    color:AppColors.red),
                padding: EdgeInsets.all(5),
                child: ARText(title:orderController.notification.toString(),
                    size: PSize.small,fontColor:AppColors.white),
              ) )
        ],
      ),
        itemBuilder: (BuildContext context) => <PopupMenuEntry<OrderNotification>>[
          for (var item in orderController.notificationList)
            PopupMenuItem<OrderNotification>(
              padding: EdgeInsets.zero,
              value: item,
              child: SizedBox(
                width: size.width,
                height: 100,
                child: Card(
                  margin: EdgeInsets.zero,
                  elevation: 8,
                  surfaceTintColor: AppColors.white,
                  color: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Expanded(flex: 1,child:customImageWidget(width: 40,height: 40,fit: BoxFit.contain,
                        radius: 0,image:"assets/app_icons/order_card_2.png",type: 2,)),
                      Expanded(flex: 4,child:Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                      child: Column(
                        children: [
                          ARText(title:item.orderStatusType.toString()=="4"||
                              item.orderStatusType.toString()=="3"?"لقد تم اكمال طلبك":
                          item.orderStatusType.toString()=="2"?item.orderStatus.toString()=="2"?"لقد تم رفض طلبك":"تم قبول الطلب":"سيشس",
                              size: PSize.small,fontColor:AppColors.blackPrint),
                          ARText(title:"رقم الطلب ${item.orderId}",
                              size: PSize.small,fontColor:AppColors.blackPrint),
                          ARText(title:"طاولة ${item.tableId}",
                              size: PSize.small,fontColor:AppColors.blackPrint),
                          ARText(title:item.date.toString(),
                              size: PSize.small,fontColor:AppColors.grey),
                        ],
                      ),
                      )),
                    ],
                  ),
                ),
              ),
            ),
        ],

        onSelected: (value) {
          context.go('/MenuScreen/OrderScreen');
        },

      )
    ],
  );
  }
