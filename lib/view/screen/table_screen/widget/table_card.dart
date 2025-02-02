import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../controller/helper/core_export.dart';
import '../../../../model/database/database_model/resturant_tables.dart';

class TableCardWidget extends StatelessWidget {
  const TableCardWidget({required this.resturantTables,
    Key? key,
    this.isCart=false,
    required this.onTap}) : super(key: key);
  final ResturantTables resturantTables;
  final bool isCart;
  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    bool isOrientation=MediaQuery.of(context).orientation == Orientation.landscape;
    AppDataController appDataController=Provider.of(context);
    return InkWell(
      onTap: onTap,
      child: Card(
          color: AppColors.white,
          surfaceTintColor: AppColors.white,
          shadowColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 10,
          child:Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex:7,child: Padding(
                    padding: EdgeInsets.all(10),
                    child: customImageWidget(width: isCart?size.width/6:size.width,
                      height: size.height,imageType: 1,fit: BoxFit.contain, colors: AppColors.greyN2,
                      radius: 15,image:resturantTables.table_icon.toString(),type: 1,),
                  )),
                  Expanded(flex:2,
                      child: ARText(title: resturantTables.name.toString(),
                        size: isOrientation?PSize.large:PSize.medium,
                        maxLines:2,
                        fontColor: AppColors.purpleColor3,
                      ),
                  ),
                ],
              ),
              Positioned(
                  child:Padding(
                    padding: EdgeInsets.only(bottom: size.height*0.045),
                    child: Column(
                      mainAxisAlignment:MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment:MainAxisAlignment.center,
                          children: [
                            Container(
                              height:50,
                              width:50,
                              decoration: BoxDecoration(
                                color:appDataController.connectCashier.type==1?resturantTables.isActive.toString()=='0'?
                                AppColors.red.withOpacity(0.4):
                                AppColors.greenColor.withOpacity(0.4):
                                resturantTables.StatusId.toString()=='2'?
                                AppColors.red.withOpacity(0.4):
                                AppColors.greenColor.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(100)
                              ),
                              child: ARText(title: resturantTables.id.toString(),
                                size: PSize.large,
                                maxLines:2,
                                fontColor:appDataController.connectCashier.type==1?resturantTables.isActive.toString()=='0'?
                                AppColors.red:AppColors.greenColor:resturantTables.StatusId.toString()=='2'?
                              AppColors.red:AppColors.greenColor
                              ),
                            )
                          ],)
                      ],
                    ),
                  )
              ),

            ],
          )),
    );

  }

}
