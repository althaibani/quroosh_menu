import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../../services/sql_server/sql_server.dart';
import '../../widget/dialog/dailog_attention.dart';



class MenuScreen extends StatefulWidget {

  const MenuScreen({Key? key}) : super(key: key);

  @override
  menuScreen createState() => menuScreen();
}

class menuScreen extends State<MenuScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      appDataController = Provider.of(context, listen: false);
      cartController = Provider.of(context, listen: false);
      if (appDataController.comparisonDateResult == -1) {
        dialogSubscriptionExpiration(context, appDataController);
      } else if (!appDataController.activeCpeSystem!) {
        dialogCloseSystem(context);
      }
      //cartController.setDefaultTable(appDataController);
    });
  }


  late AppDataController appDataController;
  late ProductsController productsController;
  late CartController cartController;
  late ServerSocket serverSocket;
  late SqlServerController sqlServerController;
  late bool visible;


  @override
  Widget build(BuildContext context) {
    appDataController = Provider.of(context);
    sqlServerController = Provider.of(context);
    serverSocket = Provider.of(context);
    OrderController orderController = Provider.of(context);
    cartController = Provider.of(context);
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return Scaffold(
      backgroundColor: AppColors.whiteApp,
      appBar: customAooBare(context:context,title:'',hideIcon: true,onTap:()async{
      },toolbarHeight:60,child:Expanded(flex: 2,child:Row(
        children: [
          Stack(
            children: [
              Padding(padding: EdgeInsets.all(5),
                child: CircularPercentIndicator(
                  radius: 25,
                  lineWidth: 2.0,
                  percent: 0.3,
                  center: Card(
                      margin: EdgeInsets.zero,
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: customImageWidget(image:
                      appDataController.appData.logoImageUrl.toString(),
                        width:  45, height:  45,type: 1,radius:100,)
                  ),
                  circularStrokeCap: CircularStrokeCap.round,
                  backgroundColor: AppColors.purpleColor2.withOpacity(0.2),
                  progressColor: AppColors.purpleColor1.withOpacity(0.4),
                ),),
              Positioned(
                  left: 0,
                  child:
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: appDataController.connectCashier.type==1?serverSocket.isConnected?
                      AppColors.greenColor:AppColors.red:sqlServerController.isConnected?
                      AppColors.greenColor:AppColors.red,
                    ),
                  )
              ),
            ],
          ),
          SizedBox(width: 5,),
          ARText(title: appDataController.connectCashier.type==1?serverSocket.isConnected?"متصل":"غير متصل":sqlServerController.isConnected?"متصل":"غير متصل",
            size: PSize.medium,
            fontColor:appDataController.connectCashier.type==1?serverSocket.isConnected?
            AppColors.greenColor:AppColors.red:sqlServerController.isConnected?
            AppColors.greenColor:AppColors.red,
          ),
        ],
      ) )),
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: size.height-size.height/2,
                width: double.infinity,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                          'assets/image_use/home_bg.jpg',
                        ),
                        fit: BoxFit.cover

                    )
                ),
                padding: EdgeInsets.symmetric(vertical: 30, horizontal: 10),
              ),
              SizedBox(
                  height: size.height /3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () async{
                          context.go("/MenuScreen/CategoriesScreen");
                        },
                        child: Container(
                          width: size.width * 0.4,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: AppColors.purpleColor1,
                          ),
                          padding: EdgeInsets.symmetric(
                              vertical: 15, horizontal: 0),
                          child: ARText(
                            title: LocaleKeys.menu.tr(),
                            fontColor: AppColors.white,
                            size: PSize.veryLarge
                            ,),
                        ),
                      ),
                    ],
                  )
              ),
            ],
          ),
          Positioned(
              top: size.height-size.height/1.6,
              child: SizedBox(
                width: size.width,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: size.height * 0.18,
                      width: size.width * 0.4,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: AppColors.purpleColor1,
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: customImageWidget(
                        image: 'assets/login_icons/logobar.png',
                        type: 2,
                        radius: 0,
                        width: double.infinity,
                        height: size.height * 0.1,
                        colors: AppColors.whiteApp,),
                    ),
                  ],
                ),
              )),
          Positioned(
              left: 30,
              bottom: 20,
              child:ARText(
                title:appDataController.appVersion.toString(),
                textAlign: TextAlign.center,
                size: PSize.large,
                fontColor: AppColors.purpleColor,
              )

          ),

        ],
      ),
    );
  }
}