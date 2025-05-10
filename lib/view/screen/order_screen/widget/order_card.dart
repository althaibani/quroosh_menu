import 'dart:math' as math;
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import '../../../../responsive_layout.dart';

class OrderCardWidget extends StatelessWidget {
  final Sales sale;
  final VoidCallback onTapCallback;
  const OrderCardWidget(
      {Key? key,
        required this.sale,
        required this.onTapCallback,
      })
      : super(
    key: key,
  );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    AppDataController appDataController = Provider.of(context);
    bool isOrientation= MediaQuery.of(context).orientation == Orientation.landscape;
    return InkWell(
      onTap: () => onTapCallback(),
      child: Stack(
        children: [
          Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),

              ),
              height: double.infinity,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 15),
              child:Column(
                children: [
                  Card(
                    margin: EdgeInsets.zero,
                    elevation: 8,
                    surfaceTintColor: AppColors.white,
                    color: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0),
                    ),
                    child: Row(
                      children: [
                        Expanded(flex: 1,child:Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            SizedBox(height: size.height*0.015,),
                            ARText(title: "${appDataController.appData.defaultCurrency} "
                                "${NumberConverter.convertPriceZero(sale.grand_total)}",
                              fontColor: AppColors.purpleColor2,size:
                              isOrientation?PSize.veryVeryLarge:PSize.large,
                              maxLines: 2,
                            ),
                            SizedBox(height: size.height*0.015,),
                            ARText(title: sale.table_name.toString()!="null"&&sale.table_name.toString()!="0"?
                            sale.table_name.toString():
                            sale.table_no.toString()!="null"&&sale.table_no.toString()!="0"?
                            sale.table_no.toString():'',
                              fontColor: AppColors.purpleColor1,
                              size: isOrientation?PSize.large:PSize.medium,
                            ),
                          ],
                        )),
                        Expanded(flex: 2,child:Padding(
                          padding: EdgeInsets.symmetric(vertical: isOrientation?20:10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              customImageWidget(width: isOrientation?size.width*0.2:size.width*0.5,height: isOrientation?size.width*0.1:size.width*0.2,fit: BoxFit.contain,
                                  radius: 0,image:"assets/app_icons/order_card_2.png",type: 2,),

                          Padding(padding: EdgeInsets.symmetric(
                              horizontal: 12,vertical: 5
                          ),
                            child:
                                  ARText(title: sale.customer.toString(),
                                    fontColor: AppColors.purpleColor1,
                                    size: isOrientation?PSize.large:PSize.medium,
                                  ),
                                )
                            ],
                          ),
                        ) ),
                      ],
                    ),
                  ),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Card(
                      margin: EdgeInsets.zero,
                      elevation: 3,
                      surfaceTintColor: AppColors.whiteApp.withOpacity(0.8),
                      color: AppColors.whiteApp,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0),
                      ),
                    child:Container(
                      width: size.width,
                      padding: EdgeInsets.symmetric(vertical: 5),
                      child: ARText(title:LocaleKeys.details.tr(),
                        fontColor: AppColors.purpleColor1,
                        size: isOrientation?PSize.large:PSize.medium,
                      ),
                    )
                  ),),
                ],
              )
          ),
          Positioned(
              left: 0,
              top: 25,
              child: CircularPercentIndicator(
                radius: 30,
                lineWidth: 2.0,
                percent: 0.3,
                center: Card(
                  margin: EdgeInsets.zero,
                  elevation: 8,
                  surfaceTintColor: AppColors.white,
                  color: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Container(
                      width: 55,
                      height: 55,
                      child:ARText(title: sale.serverOrderId!=null?sale.serverOrderId.toString():sale.id.toString(),
                        size: PSize.medium,
                        mainAxisAlignment:MainAxisAlignment.center,
                        fontColor: AppColors.purpleColor1,
                      )
                  ),
                ),
                circularStrokeCap: CircularStrokeCap.round,
                backgroundColor: AppColors.purpleColor,
                progressColor: AppColors.whiteApp,
              )),
          Positioned(
              right: 0,
              bottom: 25,
              child: CircularPercentIndicator(
                radius: 35,
                lineWidth: 2.0,
                percent: 0.3,
                center: Card(
                  margin: EdgeInsets.zero,
                  elevation: 8,
                  surfaceTintColor: AppColors.white,
                  color: sale.sale_status.toString()=="completed"||sale.sale_status.toString()=="Complete"?AppColors.greenColor.withOpacity(0.2):
                  sale.sent.toString()=="0"?AppColors.yellow1.withOpacity(0.3):
                  sale.accepted.toString()=="0"?AppColors.blueSky:
                  sale.accepted.toString()=="2"?AppColors.red.withOpacity(0.3):AppColors.blueSky,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Container(
                      width: 65,
                      height: 65,
                      child:ARText(title: sale.sale_status.toString()=="completed"||sale.sale_status.toString()=="Complete"?
                      "مكتمل":
                      sale.sent.toString()=="0"?
                      "لم يتم الارسال":"قيد المراجعة",
                        size: PSize.verySmall,
                        maxLines: 2,
                        mainAxisAlignment:MainAxisAlignment.center,
                        fontColor: sale.sale_status.toString()=="completed"||sale.sale_status.toString()=="Complete"?AppColors.greenColor:
                        sale.sent.toString()=="0"?AppColors.yellow1: AppColors.blue,
                      )
                  ),
                ),
                circularStrokeCap: CircularStrokeCap.round,
                backgroundColor: sale.sale_status.toString()=="completed"||sale.sale_status.toString()=="Complete"?AppColors.greenColor:
                sale.sent.toString()=="0"?AppColors.yellow1:
                sale.accepted.toString()=="0"?AppColors.blue:
                sale.accepted.toString()=="2"?AppColors.red:AppColors.blue,
                progressColor: AppColors.whiteApp,
              ))
        ],
      ),
    );
  }
}
