import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../model/database/database_model/drop_down_model.dart';
import '../../../../model/database/database_model/resturant_tables.dart';
import '../../../../responsive_layout.dart';
import 'components/component_widget.dart';

class TableSettingWidget extends StatelessWidget {
  TableSettingWidget({Key? key}) : super(key: key);

  late Size size;
  late bool isOrientation;
  late AppDataController appDataController;
  late CartController cartController;
  late ServerSocket serverSocket;
  late SqlServerController sqlServerController;

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    serverSocket = Provider.of(context);
    sqlServerController = Provider.of(context);
    appDataController = Provider.of(context);
    cartController = Provider.of(context);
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
              settingViewWidget(),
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

  Widget settingViewWidget() {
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
                            .Tables.tr()}"),

                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: isOrientation ? size.width * 0.1 : size
                          .width * 0.05),
                  child: Column(
                    children: [
                      ARTitleWithList<ResturantTables>(
                        title: "اختار الطاولة الرئيسية",
                        items: cartController.rRestTableList,
                        color: AppColors.white,
                        selectedItem: appDataController.resturantTables,
                        width: size.width,
                        height: size.height*0.1,
                        compareFn: (item, sItem) => item.name == sItem.name,
                        itemAsString:(u) => "${u.name}",
                        onChanged:(value){
                          appDataController.setResturantTables(value!);
                        },
                        maxHeight:  size.height*0.3,
                        dropdownValue:(context, unitsSelection){
                          return dropdownBuilder(context,unitsSelection!.name??"اختر الطاولة الرئيسية");
                        },
                        itemBuilder: (BuildContext context, ca,bool isSelected){
                          return itemBuilderWidget(context, null,ca.name,null,isSelected);
                        },

                      ),
                      switchWidget('اخفاء الطاولات', appDataController.hideTable, (value) async {
                        appDataController.setHideTable(value:value);
                      }),

                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 10,),
        ],
      ),
    );
  }


}