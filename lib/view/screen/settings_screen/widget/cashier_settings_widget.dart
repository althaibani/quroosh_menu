import 'dart:io';

import 'package:path/path.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../model/database/database_model/drop_down_model.dart';
import '../../../../responsive_layout.dart';
import '../../../widget/dialog/dialog_sql_q.dart';
import 'components/component_widget.dart';

class CashierSettingsWidget extends StatelessWidget {
  CashierSettingsWidget({Key? key}) : super(key: key);

  late Size size;
  late bool isOrientation;
  late AppDataController appDataController;
  late OrderController orderController;
  late ServerSocket serverSocket;
  late SqlServerController sqlServerController;

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    serverSocket = Provider.of(context);
    orderController = Provider.of(context);
    sqlServerController = Provider.of(context);
    appDataController = Provider.of(context);
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return ResponsiveLayout(
        mobileBody: mobileBody(context),
        tabletBody: tabletBody(context)
    );
  }

  tabletBody(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: size.width,
          margin: EdgeInsets.symmetric(horizontal: 20),
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              appDataController.connectCashier.id == null &&
                  appDataController.cashierSettingType == 1
                  ? addSettingButton()
                  :
              appDataController.cashierSettingType == 1
                  ? settingViewWidget(context)
                  : addSettingWidget(context)
            ],
          ),
        )
      ],
    );
  }

  Widget mobileBody(BuildContext context) {
    return WillPopScope(
        onWillPop: () async{
      context.go("/MenuScreen/SettingScreen");
      return Future.value(true);
    },
    child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAooBare(context: context,
            title: LocaleKeys.application_setting.tr(),
            onTap: () {
              context.go("/MenuScreen/SettingScreen");
            }),
        body: tabletBody(context)
    ));
  }

  Widget settingViewWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isOrientation ? 20 : 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.purpleColor2.withOpacity(0.02),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    titleWidget(
                        "${LocaleKeys.application_setting.tr()} ${LocaleKeys
                            .cashier.tr()}"),
                    InkWell(onTap: () {
                      appDataController.setCashierSettingType(2);
                    },child: Icon(Icons.edit,
                      color: AppColors.purpleColor1,
                    ))
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: isOrientation ? size.width * 0.1 : size
                          .width * 0.05),
                  child: Column(
                    children: [
                      rowSettingWidget2(LocaleKeys.ip_address.tr(),
                          appDataController.connectCashier.ipAddress
                              .toString()),
                      rowSettingWidget2(LocaleKeys.port.tr(),
                          appDataController.connectCashier.port.toString()),
                      rowSettingWidget2(
                          LocaleKeys.connect_cashier_automatically.tr(),
                          appDataController.connectCashier.allowConnect
                              ? LocaleKeys.Enabled.tr()
                              : LocaleKeys.unEnabled.tr(), permissions: true,
                          permissionsValue: appDataController.connectCashier
                              .allowConnect,permissionsValue2:
                      appDataController.connectCashier.type==1?
                      serverSocket.isConnected:sqlServerController.isConnected,
                        title3: appDataController.connectCashier.type==1?
                        serverSocket.isConnected ? "مرتبط" : 'غير مرتبط':
                        sqlServerController.isConnected? "مرتبط" : 'غير مرتبط',
                        three: true
                      ),
                      rowSettingWidget2(LocaleKeys.cashier.tr(),
                          serverSocket.cashierName.toString()),
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 10,),
          switchWidget('تشغيل الارتباط بالكاشير', appDataController.connectCashier.type==1?
          serverSocket.isConnected:sqlServerController.isConnected, (value) async {
            print("$value value");
            if(value){
              if(appDataController.connectCashier.type==1){
                if (!serverSocket.isConnected) {
                  if (await NetworkCheckerImplement().getLocalIPAddress()!='') {
                    await serverSocket.startConnectToServer(appDataController);
                    orderController.startCheckOrders(appDataController);
                  } else {
                    ToastWidget.getToast(LocaleKeys.wifi_wrong.tr());
                  }
                }
              }else{
                if (!sqlServerController.isConnected) {
                  if (await NetworkCheckerImplement().getLocalIPAddress()!='') {
                    if(Platform.isAndroid){
                      sqlServerController.connectToServerIos(appDataController);

                    }else{
                      sqlServerController.connectToServerIos(appDataController);
                    }
                  } else {
                    ToastWidget.getToast(LocaleKeys.wifi_wrong.tr());
                  }
                }
              }
            }else{
              if(appDataController.connectCashier.type==1){
                serverSocket.closeFlutterServer();
              }else{
                sqlServerController.closeSqlServer();
              }
            }
          }, child: serverSocket.connecting ? CircularProgressIndicator(
            strokeWidth: 3,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.purpleColor1),

          ) : null),
        ],
      ),
    );
  }

  Widget addSettingWidget(BuildContext context) {
    return Container(
      height: size.height * 0.8,
      padding: EdgeInsets.symmetric(horizontal: isOrientation ? 20 : 0),
      child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              titleWidget(
                  "${LocaleKeys.add.tr()} ${LocaleKeys.application_setting
                      .tr()} ${LocaleKeys.cashier.tr()}"),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.1),
                child: Column(
                  children: [
                    ARTitleWithList<DropDownModel2>(
                      title: "نوع جهاز الكاشير",
                      items: appDataController.connectCashierTypeList,
                      selectedItem: appDataController.connectCashierType,
                      width: size.width,
                      mandatory: true,
                      compareFn: (item, sItem) => item.name == sItem.name,
                      itemAsString: (u) => "${u.name}",
                      onChanged: (value) {
                        appDataController.setConnectCashierType(value!);
                      },
                      maxHeight: size.height * 0.3,
                      dropdownValue: (context, unitsSelection) {
                        return dropdownBuilder(
                            context, unitsSelection!.name ?? "");
                      },
                      itemBuilder: (BuildContext context, ca, bool isSelected) {
                        return itemBuilderWidget(
                            context, null, ca.name, null, isSelected);
                      },
                    ),

                    ARTitleWithField(
                      title: LocaleKeys.ip_address.tr(),
                      width: size.width,
                      controller: appDataController.ipAddressController,
                      icons: Icons.add_link_rounded,
                      hintText: appDataController.connectCashier.ipAddress ??
                          "",
                      color: AppColors.purpleColor2.withOpacity(0.02),
                      onChanged: (value) {
                        appDataController.setConnectCashierData(
                            type: 1, value: value);
                      },
                      iconsPressed: () {},
                    ),
                    ARTitleWithField(
                      title: LocaleKeys.port.tr(),
                      width: size.width,
                      icons: Icons.wifi_tethering,
                      hintText: appDataController.connectCashier.port != null
                          ? appDataController.connectCashier.port.toString()
                          : "",
                      onChanged: (value) {
                        appDataController.setConnectCashierData(
                            type: 2, value: value);
                      },
                      color: AppColors.purpleColor2.withOpacity(0.02),
                      iconsPressed: () {},
                    ),

                    appDataController.connectCashierType.id == 1 ? Container() :
                    ARTitleWithField(
                      title: "اسم قاعدة البيانات",
                      width: size.width,
                      icons: Icons.password,
                      hintText: appDataController.connectCashier.databaseName !=
                          null
                          ?
                      appDataController.connectCashier.databaseName.toString()
                          : "",
                      onChanged: (value) {
                        appDataController.setConnectCashierData(
                            type: 7, value: value);
                      },
                      color: AppColors.purpleColor2.withOpacity(0.02),
                      iconsPressed: () {},
                    ),
                    appDataController.connectCashierType.id == 1 ? switchWidget(
                        LocaleKeys.connect_cashier_automatically.tr(),
                        appDataController.connectCashier.allowConnect, (value) {
                      appDataController.setConnectCashierData(
                          type: 3, value: value);
                    },
                        color: AppColors.purpleColor2.withOpacity(0.02)) :
                    ARTitleWithField(
                      title: LocaleKeys.user_name.tr(),
                      width: size.width,
                      icons: Icons.supervised_user_circle_outlined,
                      hintText: appDataController.connectCashier.userName !=
                          null ? appDataController.connectCashier.userName
                          .toString() : '',
                      onChanged: (value) {
                        appDataController.setConnectCashierData(
                            type: 5, value: value);
                      },
                      color: AppColors.purpleColor2.withOpacity(0.02),
                      iconsPressed: () {},
                    ),
                    appDataController.connectCashierType.id == 1
                        ? Container()
                        : ARTitleWithField(
                      title: LocaleKeys.password.tr(),
                      width: size.width,
                      icons: Icons.password,
                      hintText: appDataController.connectCashier.password !=
                          null ?
                      appDataController.connectCashier.password.toString() : "",
                      onChanged: (value) {
                        appDataController.setConnectCashierData(
                            type: 6, value: value);
                      },
                      color: AppColors.purpleColor2.withOpacity(0.02),
                      iconsPressed: () {},
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        InkWell(
                          onTap: () async {
                            if (appDataController.connectCashier.ipAddress !=
                                null &&
                                appDataController.connectCashier.port != null) {
                              appDataController.addCashierSetting();
                              appDataController.setCashierSettingType(1);
                            } else {
                              ToastWidget.getToastModel(LocaleKeys.empty_fields
                                  .tr(), context);
                            }
                          },
                          child: Container(
                            color: AppColors.purpleColor1,
                            width: isOrientation ? size.width / 4 : size.width /
                                3,
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.02),
                            child: ARText(
                              title: LocaleKeys.add.tr(), size: PSize.medium,),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            appDataController.setCashierSettingType(1);
                            appDataController.restCashierSetting();
                          },
                          child: Container(
                            width: isOrientation ? size.width / 4 : size.width /
                                3,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: AppColors.purpleColor1,
                                    width: 2)
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.02),
                            child: ARText(title: LocaleKeys.cancel.tr(),
                              size: PSize.medium,
                              fontColor: AppColors.purpleColor1,),
                          ),
                        ),
                      ],
                    )

                  ],
                ),
              )

            ],
          )),
    );
  }

  Widget addSettingButton() {
    return InkWell(
      onTap: () {
        appDataController.setCashierSettingType(2);
      },
      child: Container(
        width: isOrientation ? size.width / 4 : size.width / 1.5,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        margin: EdgeInsets.symmetric(vertical: 120),
        decoration: BoxDecoration(
          color: AppColors.purpleColor2.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ARText(
              title: "${LocaleKeys.add.tr()} ${LocaleKeys.application_setting
                  .tr()} ${LocaleKeys.cashier.tr()}",
              size: PSize.large,
              fontColor: AppColors.purpleColor2,
            ),
            Icon(Icons.add, color: AppColors.purpleColor2, size: 40,)
          ],
        ),
      ),
    );
  }
}