import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/view/screen/settings_screen/widget/cashier_settings_widget.dart';
import 'package:quroosh_menu/view/screen/settings_screen/widget/components/component_widget.dart';
import 'package:quroosh_menu/view/screen/settings_screen/widget/printer_add_widget.dart';
import 'package:quroosh_menu/view/screen/settings_screen/widget/settings_menu_widget.dart';
import 'package:quroosh_menu/view/screen/settings_screen/widget/table_setting_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import '../../../responsive_layout.dart';
import '../../widget/dialog/dailog_attention.dart';
import 'printer_widget/add_printer.dart';






class SettingScreen extends StatefulWidget {
  const SettingScreen();
  @override
  State<SettingScreen> createState() => settingScreen();
}

class settingScreen extends State<SettingScreen> {

  String printerText = LocaleKeys.Printer_name.tr();
  String ipPrinter = "";
  bool? addItemToCartScreen = false;
  TextEditingController ipPntroller = TextEditingController();
  TextEditingController ipPntroller2 = TextEditingController();

  late AppDataController appDataController;
  late CustomerController customerController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      appDataController = Provider.of(context, listen: false);
      CartController cartController = Provider.of(context, listen: false);
      ServerSocket serverSocket = Provider.of(context, listen: false);
      appDataController.setSettingChild(CashierSettingsWidget());
      appDataController.setCashierSettingType(1);
      cartController.getTables(appDataController,serverSocket,allTable: true);
    });
  }
  bool openPrinter = false;
  setOpenPrinter(value) {
    setState(() {
      openPrinter = value;
    });
  }
  late Size size;

  @override
  Widget build(BuildContext context) {

    customerController = Provider.of(context);
    appDataController = Provider.of(context);
    size = MediaQuery.of(context).size;
    return ResponsiveLayout(
        mobileBody: mobileBody(),
        tabletBody:  tabletBody()
    );
  }

  Widget tabletBody(){
    return WillPopScope(
        onWillPop: () async{
      context.go("/MenuScreen");
      return Future.value(true);
    },
    child: Scaffold(
        appBar: customAooBare(context:context,title:LocaleKeys.application_setting.tr(),hideIcon: true,onTap:(){
          context.go("/MenuScreen");
        }),
        backgroundColor: AppColors.whiteApp,
        body:Stack(
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Expanded(flex:1,child:SettingMenuWidget()),
                    const SizedBox(width: 10,),
                    Expanded(flex:7,child:appDataController.childSetting)
                  ],
                ),
              ],
            ),
            Positioned(
                top: 20,
                child: SizedBox(
                  width: size.width,
                  child:TopMenuWidget(hideMENU: true,onTap:  (){
                    context.go("/MenuScreen");
                  },),
                )),

          ],
        )));
  }
  Widget mobileBody(){
    Size size = MediaQuery.of(context).size;
    return WillPopScope(
        onWillPop: () async{
      context.go("/MenuScreen");
      return Future.value(true);
    },
    child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        body:CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                leading: IconButton(onPressed:
                    (){      context.go("/MenuScreen");
                    }, icon: const Icon(Icons.arrow_back)),
                expandedHeight: size.height*0.3,
                flexibleSpace: FlexibleSpaceBar(
                  title: ARText(title:LocaleKeys.application_setting.tr(), size: PSize.medium,fontColor: AppColors.white,),
                  centerTitle: false,
                  background:Container(
                      decoration: BoxDecoration(
                        gradient: AppColors.appGradient(),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          customImageWidget(image: appDataController.appData.logoImageUrl.toString(), width:  size.height * 0.15, height:  size.height * 0.15,type: 1,radius:100,)
                        ],
                      ) ),
                ),
              ),
        SliverList(delegate: SliverChildListDelegate([
          SizedBox(height: 10,),
          mainRowSetting("اعدادات الكاشير",Icons.expand_circle_down_outlined,(){
            appDataController.setSettingChild( CashierSettingsWidget());
            context.go('/MenuScreen/SettingScreen/CashierSettingsWidget');
          }),
          mainRowSetting("اعدادات الطاولات",Icons.table_bar_outlined,(){
            appDataController.setSettingChild( TableSettingWidget());
            context.go('/MenuScreen/SettingScreen/TableSettingWidget');
          }),

          mainRowSetting(LocaleKeys.printer_settings.tr(),Icons.print_outlined,(){
            appDataController.setSettingChild(PrinterScreen());
            context.go('/MenuScreen/SettingScreen/PrinterScreen');
          }),
        ])),
            ]
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 10,
          color: AppColors.white,
          surfaceTintColor: AppColors.white,
          child: InkWell(
              onTap: () async{
                UserLoginController userLoginController = UserLoginController();
                if(await userLoginController.verifyDataUpload()){
                  ToastWidget.getToastModel(LocaleKeys.Please_sync_data_before_logging_out.tr(),context);
                }else{
                  dialogLogout(context,appDataController);
                }
              },
              child: Container(
                width: double.infinity,
                height: size.height * 0.1,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: AppColors.appGradient(),
                ),
                child: Text(
                  LocaleKeys.log_out.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "Almarai",
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: size.width * 0.03,
                  ),
                ),
              )),
        )
    ));

  }

}

class SettingMobileScreen extends StatelessWidget {
  const SettingMobileScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    AppDataController appDataController = Provider.of(context);
    return ResponsiveLayout(
        mobileBody: appDataController.childSetting,
        tabletBody:  const SettingScreen()
    );
  }
}