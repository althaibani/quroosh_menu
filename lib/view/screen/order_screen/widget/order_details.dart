import 'dart:math';
import 'dart:math' as Math;
import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../model/database/database_model/sale_items.dart';
import '../../../../model/database/database_model/sales.dart';
import '../../../../model/t_keys.g.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';

import '../../../widget/shared_components/done_pay_pop.dart';




class OrderDetails extends StatelessWidget {
  final bool isTab;
  final Sales order;
  final List<SaleItems> orderItemsList;
  OrderDetails({this.isTab=false,required this.order,required this.orderItemsList});
  WaterEffectPainter _waterEffectPainter = new WaterEffectPainter();
  late bool isOrientation;
  late Size size;
  late AppDataController appDataController;
  late OrderController orderController;
  late ServerSocket serverSocket;
  late CartController cartController;
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    cartController=Provider.of(context);
    orderController=Provider.of(context);
    appDataController=Provider.of(context);
    serverSocket=Provider.of(context);
    return mobileBody(context);
  }

  mobileBody(BuildContext context){
    return Scaffold(
      appBar: !isOrientation?customAooBare(context:context,title:LocaleKeys.order_data.tr(),hideIcon: isTab,onTap:()async{
        Navigator.pop(context);
      }):null,
      body: Column(
          children: [
            Expanded(flex:9,child:Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 15,
                      spreadRadius: 3,
                      offset: Offset(2, -4),
                    ),
                  ],
                ),
                margin: EdgeInsets.only(top: size.height*0.03,bottom: size.height*0.01,right: size.width*0.005,left: size.width*0.005),
                child: CustomPaint(
                  // lets make custom painter
                  // ops..let make responsive painter
                  foregroundPainter: _waterEffectPainter,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(height: 10,),
                      Padding(padding: EdgeInsets.symmetric(vertical: size.height*0.003),
                          child: ARText(title: LocaleKeys.order_data.tr(), size: PSize.medium,fontColor: AppColors.secondlyColor,)),
                      Padding(padding: EdgeInsets.symmetric(vertical: size.height*0.003),
                          child: ARText(title: "${LocaleKeys.order_number.tr()} # ${order.serverOrderId!=null?order.serverOrderId.toString():order.id!=null?order.id.toString():""}", size: PSize.medium,fontColor: AppColors.purpleColor,)),
                      Padding(padding: EdgeInsets.symmetric(vertical: size.height*0.003),
                          child: ARText(title: DateConverter.dateToDateAndTime(order.date), size: PSize.medium,fontColor: AppColors.purpleColor,)),
                      Padding(padding: EdgeInsets.symmetric(vertical: size.height*0.003),
                          child: ARText(title: order.customer??"", size: PSize.medium,fontColor: AppColors.purpleColor,)),
                      const Divider(thickness: 1,indent: 5,endIndent: 11,),
                      Row(children: [
                        Expanded(flex: 3,child: ARText(title: LocaleKeys.product_name.tr(), size: PSize.small,fontColor: AppColors.purpleColor,)),
                        Expanded(flex: 1,child: ARText(title: LocaleKeys.quantum.tr(), size: PSize.small,fontColor: AppColors.purpleColor,)),
                        Expanded(flex: 1,child: ARText(title: LocaleKeys.price.tr(), size: PSize.small,fontColor: AppColors.purpleColor,)),
                        Expanded(flex: 1,child: ARText(title: LocaleKeys.total.tr(), size: PSize.small,fontColor: AppColors.purpleColor,)),
                      ],),
                      const Divider(thickness: 1,indent: 5,endIndent: 11,),
                      Expanded(child: ListView.builder(
                          itemCount: orderItemsList.length,
                          padding: EdgeInsets.zero,
                          itemBuilder: (context, index) {
                            return Container(
                                padding: EdgeInsets.symmetric(horizontal: size.width*0.01,vertical: size.height*0.005),
                                child:Column(
                                  children: [
                                    Row(children: [
                                      Expanded(flex: 3,child: ARText(title: orderItemsList[index].product_name, size: PSize.small,fontColor: AppColors.greyN2,)),
                                      Expanded(flex: 1,child: ARText(title: NumberConverter.convertPriceZero(orderItemsList[index].unit_quantity), size: PSize.small,fontColor: AppColors.greyN2,)),
                                      Expanded(flex: 1,child: ARText(title: NumberConverter.convertPriceZero(orderItemsList[index].unit_price), size: PSize.small,fontColor: AppColors.greyN2,)),
                                      Expanded(flex: 1,child: ARText(title: NumberConverter.convertPriceZero(orderItemsList[index].subtotal), size: PSize.small,fontColor: AppColors.greyN2,)),
                                    ],),
                                    const Divider(thickness: 1,indent: 5,endIndent: 11,),
                                  ],
                                ));
                          }),
                      ),
                      salesDetailsRow(context,LocaleKeys.biller.tr(), order.biller??"",hide: true,color: AppColors.greyN2),
                      salesDetailsRow(context, LocaleKeys.total_before_tax.tr(), NumberConverter.convertPriceZero(order.total),color: AppColors.greyN2),
                      salesDetailsRow(context,LocaleKeys.tax.tr(), NumberConverter.convertPriceZero(order.total_tax),color: AppColors.greyN2),
                      NumberConverter.convertPriceZero(order.total_discount)=="0.00" ?Container():salesDetailsRow(context, LocaleKeys.discount.tr(), NumberConverter.convertPriceZero(order.total_discount)),
                      NumberConverter.convertPriceZero(order.shipping)=="0.00" ?Container():salesDetailsRow(context, LocaleKeys.Shipping.tr(), NumberConverter.convertPriceZero(order.shipping)),
                      salesDetailsRow(context, LocaleKeys.amount_required.tr(), NumberConverter.convertPriceZero(order.grand_total),color: AppColors.black),
                      salesDetailsRow(context, LocaleKeys.table_number.tr(), order.table_name.toString()!='null'?order.table_name.toString():order.table_no.toString()=='0'?"":order.table_no.toString(),color: AppColors.black,hide: true),
                      salesDetailsRow(context, LocaleKeys.Order_status.tr(), order.sale_status==null?'':order.sale_status.toString()=="completed"?"مكتمل":"غير مكتمل" ,hide: true),
                      order.note.toString()=="" || order.note.toString()=="null"?Container():salesDetailsRow(context,LocaleKeys.note.tr(), order.note.toString()),
                    ],
                  ),
                ))),
            Expanded(flex:1,child:Container(
                margin: EdgeInsets.symmetric(vertical: size.height*0.01,horizontal: size.width*0.005),
                alignment: Alignment.center,
                width: size.width,
                decoration: BoxDecoration(color: Theme.of(context).cardColor,
                ),
                child:DottedBorder(
                    color: Colors.grey,//color of dotted/dash line
                    borderType : BorderType.RRect,
                    strokeWidth: 2, //thickness of dash/dots
                    dashPattern: [11,4],
                    radius: Radius.circular(20),
                    //dash patterns, orderController.paperFontSize is dash width, 6 is space width
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        order.sent.toString()=='0'?InkWell(
                            onTap: ()async{
                              await orderController.setOrderForReSend(
                                appDataController: appDataController,
                                sales: order,
                                saleItemsList: orderItemsList
                              );
                              if(serverSocket.isConnected){
                                await serverSocket.sendOrderToServer(appDataController,orderController.orderData.orders!).then((onValue){
                                  if(onValue==1){
                                    doneDialogPop();
                                  }else if(onValue==3){
                                    ToastWidget.getToastModel("يرجئ اضافة اعدادات الكاشير", context);
                                  }else{
                                    doneDialogPop(type: 2);
                                  }
                                });
                              }else{
                              }
                            },
                            child: Container(
                              height: size.height*0.05,
                              width: isOrientation?size.width*0.1:size.width*0.44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.purpleColor2,
                              ),
                              margin: EdgeInsets.symmetric(horizontal: size.width*0.005,vertical: size.height*0.01),
                              child: ARText(title:"اعادة ارسال", size: PSize.small,fontColor: AppColors.white,),

                            )
                        )
                            :Container(),
                        InkWell(
                            onTap: ()async{
                              await cartController.setOrderData(appDataController,serverSocket,order);
                              context.go('/MenuScreen/CategoriesScreen');
                            },
                            child: Container(
                              height: size.height*0.05,
                              width: isOrientation?order.sent.toString()=='0'?size.width*0.1:size.width*0.2:order.sent.toString()=='0'?size.width*0.44:size.width*0.9,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.purpleColor2,
                              ),
                              margin: EdgeInsets.symmetric(horizontal: size.width*0.005,vertical: size.height*0.01),
                              child: ARText(title:LocaleKeys.Edit.tr(), size: PSize.small,fontColor: AppColors.white,),

                            )
                        ),

                      ],))))

          ]),
    );
  }

  salesDetailsRow(BuildContext context,contact,details,{bool hide =false,Color? color}){
    return Container(
      decoration: BoxDecoration(
      ),
      padding: EdgeInsets.symmetric(horizontal: size.width*0.01,vertical: size.height*0.005),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ARText(title: "$contact :" , size: PSize.medium,fontColor: color??AppColors.purpleColor,),
          ARText(title:"${hide?"":appDataController.appData.defaultCurrency??""} $details", size: PSize.medium,fontColor: color??AppColors.purpleColor,),
        ],
      ),
    );
  }
}

class WaterEffectPainter extends CustomPainter with ChangeNotifier {
  double? animationValue = 10;
  double? sliderValue = 3;
  double? degree2Radian;

  WaterEffectPainter() {
    this.degree2Radian = Math.pi / 180.0;
  }

  @override
  void paint(Canvas canvas, Size size) {
    List<Map<String, dynamic>> waves = [];

    // increment ,front on top
    waves.addAll([
      {
        'speed': 1.0,
        'paint': Paint()
          ..color = Colors.white
          ..style = PaintingStyle.fill,
        'stroke': Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
        'offsetX': 0.0, // make ocean offset x axis later,
        'bend': 5.0 // make each ocean bend different
      },
    ]);

    buildWaves(canvas, size, waves: waves, offsetY: 30.0);

    // yeay.. lastly, make reverse for ocean
  }

  void buildWaves(Canvas canvas, Size size,
      {List<Map<String, dynamic>>? waves, offsetY = 10.0}) {
    double offsetYValue = -(offsetY * waves!.length-20);

    waves!.reversed.toList().asMap().entries.forEach((row) {
      Path pathWave = new Path();
      Paint paint = row.value['paint'];
      Paint paintStroke = row.value['stroke'];
      double bend = row.value['bend'] ?? 7.0;
      double speed = row.value['speed'] ?? 5.0;
      bool reverse = row.value['reverse'] ?? false;

      offsetYValue += row.key != 0 ? offsetY : 0;

      // make stroke

      // how to make multiple ocean?
      // lets duplicate

      // let generate function generate wave sin so we can use for later
      pathWave.extendWithPath(
          generateSinWave(size,
              totalPoint: 23,
              bendRadius: 6,
              speedWave: 1,
              reverse: true),
          Offset(0, offsetYValue)); // make ocean shadow more top
      canvas.drawPath(pathWave, paintStroke);

      pathWave.lineTo(size.width, size.height-size.height*0.99);
      pathWave.lineTo(0, size.height-size.height*0.99);

      canvas.drawPath(pathWave, paint);
    });

    // can see stroke on right ocean..not good..
  }

  Path generateSinWave(size,
      {double? bendRadius,
        double? totalPoint,
        double? speedWave: 11,
        bool? reverse}) {
    // generate list sin wave offset point
    List<Offset> sinWaves = [];
    for (int i = 0; i <= size.width; i++) {
      sinWaves.add(new Offset(
          i.toDouble(),
          sin((speedWave! *
              (reverse!
                  ? 2- this.animationValue!
                  : this.animationValue!) *
              363 -
              i * totalPoint!) %
              260 *
              degree2Radian!) *
              bendRadius!));
    }

    Path path = new Path();
    path.addPolygon(sinWaves.toList(), false);
    return path;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // later can customize
    return true;
  }

  setAnimationValue(double value) {
    this.animationValue = value;
    this.notifyListeners();
    // we use change notifier in painter
  }

  void setSliderHeight(double value) {
    this.sliderValue = value;
    this.notifyListeners();
  }
}
