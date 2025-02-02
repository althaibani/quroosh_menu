import 'package:quroosh_menu/view/screen/table_screen/widget/table_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';

import '../categories_screen/categories_screen.dart';




class TableScreen extends StatefulWidget {
  final bool fromCart;
  const TableScreen({Key? key,this.fromCart=false});
  @override
  tableScreen createState() => tableScreen();
}

class tableScreen extends State<TableScreen> {
  late OrderController orderController;
  late AppDataController appDataController;
  late CartController cartController;
  late ServerSocket serverSocket;
  late bool isOrientation ;
  late Size size;
  var start = DateFormat("yyyy-MM-dd",'en').format(DateTime.now());
  var end = DateFormat("yyyy-MM-dd",'en').format(DateTime.now());
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      serverSocket = Provider.of(context,listen: false);
      cartController = Provider.of(context,listen: false);
      appDataController=Provider.of(context,listen: false);
      cartController.getDept(appDataController,serverSocket);
    });
  }



  int? indexColors = 0;

  setIndexColors(index) {
    setState(() {
      indexColors = index;
    });
  }

  TextEditingController salesFilterC = TextEditingController();


  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    orderController = Provider.of(context);
    isOrientation=MediaQuery.of(context).orientation == Orientation.landscape;
    appDataController = Provider.of(context);
    cartController = Provider.of(context);
    return ResponsiveHelper(
      mobileScreen: bodyScreen(false),
      tabletScreen: bodyScreen(true),
    );
  }
  bodyScreen(bool isTab){
    return Scaffold(
      appBar: customAooBare(context:context,title:LocaleKeys.Tables.tr(),hideIcon:
      isTab?true:false,onTap:(){
        context.go("/MenuScreen");
      }),
      backgroundColor: AppColors.whiteApp,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(flex: 1,
                  child: ListView.builder(
                      itemCount: appDataController.hideTable?0:cartController.deptList.length,
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(
                          horizontal: size.width * 0.01,
                          vertical: size.height * 0.005),
                      itemBuilder: (context, index) {
                        return
                          InkWell(
                              onTap: () async {
                                await cartController.setDept(cartController.deptList[index]);
                                await cartController.getTables(appDataController,serverSocket);
                              },
                              child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 2),
                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                  height: size.height * 0.08,
                                  alignment: Alignment.center,
                                  child: ARText(title: cartController.deptList[index].name.toString()
                                      .toString(),
                                    size: PSize.large,
                                    fontColor:  cartController.deptList[index].id != cartController.dept.id
                                        ? AppColors.greyN2
                                        : AppColors.blackPrint,)

                              ));
                      })
              ),
              Expanded(flex:10,child: cartController.rRestTableList.isNotEmpty ?
              Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                child: cartController.loading?SizedBox(
                  height: size.height,
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 5,
                      valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
                    ),
                  ),
                ):GridView.builder(

                    itemCount: appDataController.hideTable?0:cartController.rRestTableList.length,
                    padding: EdgeInsets.zero,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isTab?isOrientation?4:3:2,
                        mainAxisSpacing: size.height * 0.01,
                        childAspectRatio: isTab?isOrientation?size.width / (size.height / 1):size.width / (size.height / 1.5):size.width / (size.height / 1.8),
                        crossAxisSpacing: isTab?size.width * 0.01:size.width * 0.03),
                    itemBuilder: (context, index) {

                        return TableCardWidget(
                        resturantTables: cartController.rRestTableList[index],
                        onTap: () async{
                          if(appDataController.connectCashier.type==1){
                            if(cartController.rRestTableList[index].isActive.toString()=='1'){
                              cartController.setRestTable(cartController.rRestTableList[index]);
                              cartController.setInvoiceOrderData();
                              if(widget.fromCart!){
                                context.go('/MenuScreen/CartScreen');
                              }else{
                                context.go('/MenuScreen/CategoriesScreen');
                              }
                            }else{
                              ToastWidget.getToast("الطاولة محجوزة");
                            }
                          }else{
                            if(cartController.rRestTableList[index].StatusId.toString()!='2'){
                              cartController.setRestTable(cartController.rRestTableList[index]);
                              cartController.setInvoiceOrderData();
                              if(widget.fromCart!){
                                context.go('/MenuScreen/CartScreen');
                              }else{
                                context.go('/MenuScreen/CategoriesScreen');
                              }
                            }else{
                              ToastWidget.getToast("الطاولة محجوزة");
                            }
                          }

                        },
                      );
                    }),
              ) :
              Container(
                height: size.height,
                width: size.width,
                alignment: Alignment.center,
                child: ARText(title: LocaleKeys.No_results_found.tr(),
                  size: PSize.medium,
                  fontColor: AppColors.black,
                ),
              ),
              )
            ],
          ),
          !isTab&&!isOrientation?Container():Positioned(
              top: 20,
              child: SizedBox(
                width: size.width,
                child:TopMenuWidget(hideMENU: true,onTap:  (){
                  context.go("/MenuScreen");
                },),
              )),
        ],
      ),
    );
  }

  customButton(title, index, onTap) {
    return InkWell(onTap: onTap, child: Container(
      height: size.height * 0.05,
      decoration: BoxDecoration(
        color: index==indexColors?Theme.of(context).primaryColor:Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.white,width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 1,
            offset: Offset(0, 0),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: isOrientation?size.width * 0.015:size.width * 0.04),
      margin: EdgeInsets.symmetric(horizontal: isOrientation?size.width * 0.0:size.width * 0.01),
      alignment: Alignment.center,
      child: ARText(title: title, size: PSize.medium,mainAxisAlignment: MainAxisAlignment.center,textAlign: TextAlign.center,fontColor:index==indexColors?AppColors.white:AppColors.blackPrint),
    ));
  }

}


