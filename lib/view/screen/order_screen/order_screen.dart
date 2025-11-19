import 'package:quroosh_menu/view/screen/order_screen/widget/order_card.dart';
import 'package:quroosh_menu/view/screen/order_screen/widget/order_details.dart';
import 'package:quroosh_menu/view/screen/order_screen/widget/order_list.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import '../../../responsive_layout.dart';
import '../../widget/dialog/dialog_order_filter.dart';
import '../../widget/shared_components/search_widget.dart';




class OrderScreen extends StatefulWidget {
  const OrderScreen({Key? key});
  @override
  orderScreen createState() => orderScreen();
}

class orderScreen extends State<OrderScreen> {
  late OrderController orderController;
  late AppDataController appDataController;
  late ServerSocket serverSocket;
  late CartController cartController;
  late bool isOrientation ;
  late Size size;
  var start = DateFormat("yyyy-MM-dd",'en').format(DateTime.now());
  var end = DateFormat("yyyy-MM-dd",'en').format(DateTime.now());
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 1)).then((v)=>getOrder());

    });
  }
  getOrder()async{
    orderController = Provider.of(context,listen: false);
    serverSocket = Provider.of(context,listen: false);
    appDataController = Provider.of(context,listen: false);
    if(await NetworkCheckerImplement().getLocalIPAddress()!=''&&appDataController.connectCashier.type==1){
      orderController.getOrderFromServer(appDataController,serverSocket);
    }else{
      orderController.getOrderForScreen(appDataController);
    }
    orderController.setOrderNotification(type: 2);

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
      mobileScreen: mobileScreen(),
      tabletScreen: ResponsiveLayout(
        mobileBody: mobileScreen(isTab:true),
        tabletBody: tabletScreen(),
      ),
    );

  }
  tabletScreen(){
    return Scaffold(
      backgroundColor: AppColors.whiteApp,
      appBar: customAooBare(context:context,title:LocaleKeys.pending_orders.tr(),hideIcon: true,onTap:()async{
        context.go("/MenuScreen");
        await Future.delayed(Duration(milliseconds: 100));
        orderController.restData();
        cartController.restData();
      }),
      body: Stack(
        children: [

          Row(
            children: [
              Expanded(flex:5,child:Column(
                children: [
                  Expanded(flex: 1,child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: (){
                          },
                          child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: AppColors.purpleColor3,
                                  borderRadius: BorderRadius.circular(100)
                              ),
                              child: Icon(Icons.search,
                                color: AppColors.white,
                                size: 30,
                              )
                          ),
                        ),
                        SearchWidget(
                          controller: orderController.invoiceFilterController,
                          onChanged: orderController.ordersFilter,
                          width: isOrientation?size.width/2:size.width/1.3,
                        ),

                        InkWell(
                          onTap: (){
                            dialogOrderFilter(context);
                          },
                          child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: AppColors.purpleColor3,
                                  borderRadius: BorderRadius.circular(100)
                              ),
                              child: Icon(Icons.filter_list_sharp,
                                color: AppColors.white,
                                size: 30,
                              )
                          ),
                        ),
                      ],
                    ),
                  )
                  ),
                  Expanded(flex: 9,child:
                  OrderListWidget(rowCount: 3,childAspectRatio: 1.02,
                    crossAxisSpacing: 5,)

                  ),
                ],
              )),
              Expanded(
                  flex: 2, child: OrderDetails(order:
              orderController.order,
                isTab: true,
                orderItemsList: orderController.orderItemsList,)),
            ],
          ),
          Positioned(
              top: size.height*0.01,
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
  mobileScreen({bool isTab=false}){
    return Scaffold(
      backgroundColor: AppColors.whiteApp,
      appBar: customAooBare(context:context,title:LocaleKeys.pending_orders.tr(),hideIcon: isTab,onTap:()async{
        context.go("/MenuScreen");
        await Future.delayed(Duration(milliseconds: 100));
        orderController.restData();
        cartController.restData();
      }),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(flex: 1,child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: (){
                      },
                      child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: AppColors.purpleColor3,
                              borderRadius: BorderRadius.circular(100)
                          ),
                          child: Icon(Icons.search,
                            color: AppColors.white,
                            size: 30,
                          )
                      ),
                    ),
                    SearchWidget(
                      controller: orderController.invoiceFilterController,
                      onChanged: orderController.ordersFilter,
                      width: isOrientation?size.width/2:size.width/1.5,
                    ),

                    InkWell(
                      onTap: (){
                        dialogOrderFilter(context);
                      },
                      child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: AppColors.purpleColor3,
                              borderRadius: BorderRadius.circular(100)
                          ),
                          child: Icon(Icons.filter_list_sharp,
                            color: AppColors.white,
                            size: 30,
                          )
                      ),
                    ),
                  ],
                ),
              )
              ),

              Expanded(flex: 9,child:
              Padding(padding: EdgeInsets.symmetric(vertical: 5),
              child: OrderListWidget(rowCount: 1,
                childAspectRatio: 2.3,
                crossAxisSpacing: 1,),)
              ),
            ],
          ),
          isTab?Positioned(
              top: size.height*0.05,
              child: SizedBox(
                width: size.width,
                child:TopMenuWidget(hideMENU: true,onTap:  (){
                  context.go("/MenuScreen");
                },),
              )):Container(),
        ],
      ),
    );
  }

}


