import 'dart:math' as math;
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'order_card.dart';
import 'order_details.dart';

class OrderListWidget extends StatelessWidget {
  final int rowCount;
  final double childAspectRatio;
  final double crossAxisSpacing;
  const OrderListWidget(
      {Key? key,
        required this.rowCount,
        required this.childAspectRatio,
        required this.crossAxisSpacing,
      })
      : super(
    key: key,
  );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    OrderController orderController = Provider.of(context);
    AppDataController appDataController = Provider.of(context);
    ServerSocket serverSocket = Provider.of(context);
    CartController cartController = Provider.of(context);
    bool isOrientation= MediaQuery.of(context).orientation == Orientation.landscape;
    return RefreshIndicator(
        onRefresh: (){
          return orderController.onRefreshOrder(appDataController,serverSocket,orderController);
        },
        child:orderController.loading?SizedBox(
          height: size.height,
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 5,
              valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
            ),
          ),
        ):GridView.builder(
        itemCount: orderController.orderList.length,
        padding: EdgeInsets.zero,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: rowCount,
            mainAxisSpacing: 10,
            childAspectRatio: childAspectRatio,
            crossAxisSpacing: crossAxisSpacing),
        itemBuilder: (context, index) {
          return OrderCardWidget(
              sale: orderController.orderList[index],
              onTapCallback: ()async{
                if(orderController.orderList[index].sale_status.toString()!="completed"&&orderController.orderList[index].sale_status.toString()!="Complete"){
                  await orderController.setOrderData(orderController.orderList[index],serverSocket,appDataController);
                  if(!isOrientation){
                    RouteHelper.getPage(OrderDetails(order:orderController.orderList[index],
                      orderItemsList: orderController.orderItemsList,), context);
                  }
                }else{
                  ToastWidget.getToastModel(LocaleKeys.No_transaction_performed_invoice.tr(), context);
                }
              });
        }));
  }

}

