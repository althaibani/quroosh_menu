import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';

import '../../../../responsive_layout.dart';
import '../../../widget/shared_components/list_item_widget.dart';
import '../../../widget/shared_components/search_widget.dart';
import 'add_new_customer_screen.dart';

class CustomerListScreen extends StatelessWidget {
  final bool showAppBar;
  CustomerListScreen({Key? key,required this.showAppBar}) : super(key: key);

  late Size size;
  late AppDataController appDataController ;
  late CustomerController customerController ;
  late CartController cartController ;
  late bool isOrientation ;

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    appDataController = Provider.of(context);
    customerController = Provider.of(context);
    cartController = Provider.of(context);
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return ResponsiveLayout(
        mobileBody: mobileBody(context),
        tabletBody:  tabletBody(context)
    );
  }

  Widget tabletBody(BuildContext context){
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: size.width,
          margin: EdgeInsets.symmetric(horizontal: size.width * 0.01, vertical: size.height * 0.01),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.purpleColor, width: 3),),
          child: Column(
            children: [
              showAppBar?Container():Container(
                  height: size.height / 16,
                  width: double.infinity,
                  color: AppColors.purpleColor,
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.01),
                  child: Row(
                    children: [
                      Text(LocaleKeys.customer.tr(),
                          style: GoogleFonts.notoKufiArabic(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18)),
                    ],
                  )),
              SizedBox(height: size.height * 0.01,),
              bodyWidget(context)
            ],
          ),
        ),
      ],
    );
  }
  Widget mobileBody(BuildContext context) {
    return bodyWidget(context);
  }
  Widget bodyWidget(BuildContext context) {
    return Form(
      child: SingleChildScrollView(
        child: Container(
          height: isOrientation ? showAppBar?size.height / 1.2:size.height / 1.3 : size.height / 1.1,
          color: Colors.white,
          margin: EdgeInsets.symmetric(horizontal:size.width * 0.01,vertical: size.height * 0.01),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SearchWidget(
                controller: customerController.customerFilterController,
                onChanged: customerController.customerFilter,
                width: isOrientation?size.width/2:size.width/1.1,
              ),
              ListItemWidget(
                title1: "ID",
                title2: LocaleKeys.company.tr(),
                title3: LocaleKeys.phone.tr(),
                title4: LocaleKeys.Tax_Number.tr(),
                widget: Expanded(flex: 1,child: InkWell(
                    onTap: () {
                      customerController.restData();
                      customerController.setCustomerCode();
                      customerController.setCustomerWidget(AddNewCustomerScreen(showAppBar: showAppBar,));
                    },
                    child:Container(
                        padding: EdgeInsets.symmetric(vertical: size.height * 0.01, horizontal: isOrientation?size.width * 0.015:0),
                        margin: EdgeInsets.symmetric(vertical:size.height * 0.01,horizontal: isOrientation?size.width * 0.01:0 ),
                        decoration: BoxDecoration(
                            color: AppColors.purpleColor,
                            borderRadius: BorderRadius.circular(10)
                        ),
                        child: isOrientation?Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ARText(title: LocaleKeys.add_customer.tr(),
                              size: PSize.small,
                              fontColor: AppColors.white,),
                            SizedBox(width: size.width * 0.005,),
                            Icon(Icons.add_task_rounded,
                              color: AppColors.white,size: 25,)
                          ],
                        ):ARText(title: LocaleKeys.add_customer.tr(),
                          size: PSize.small,
                          fontColor: AppColors.white,),
                    )),),
              ),
              customerController.customerList.isNotEmpty? SizedBox(
                height:isOrientation?size.height / 1.75:size.height / 1.4 ,
                child: ListView.builder(
                  itemCount: customerController.customerList.length,
                  padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.0,
                      horizontal: size.width * 0.00),
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    return ListItemWidget(
                      api: customerController.customerList[index].api.toString(),
                      id: customerController.customerList[index].id.toString(),
                      title1: customerController.customerList[index].company.toString(),
                      title2: customerController.customerList[index].phone.toString(),
                      title3: customerController.customerList[index].vat_no.toString(),
                      widget: Expanded(flex: 1,child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                              onTap: () async{
                                customerController.restData();
                                await customerController.setCustomerData(customerController.customerList[index]);
                                customerController.setCustomerWidget(AddNewCustomerScreen(showAppBar: showAppBar,));
                              },
                              child:Container(
                                  margin: EdgeInsets.symmetric(vertical: 5),
                                  padding: EdgeInsets.symmetric(vertical:10,horizontal: 10),
                                  decoration: BoxDecoration(
                                      color: AppColors.purpleColor,
                                      borderRadius: BorderRadius.circular(100)
                                  ),
                                  child: Icon(Icons.mode_edit_outlined,
                                    color: AppColors.white,)
                              )
                          )
                        ],
                      ),),
                    );
                  },
                ),
              ):Container(
                  height:size.height / 1.7 ,
                  alignment: Alignment.center,
                  child: ARText(title: LocaleKeys.No_results_found.tr(),
                    size: PSize.large,fontColor: AppColors.black,)
              ),
            ],
          ),
        ),
      ),
    );
  }
  }


