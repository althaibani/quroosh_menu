import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'customer_list_screen.dart';



class AddNewCustomerScreen extends StatelessWidget {
  final bool showAppBar;
  AddNewCustomerScreen({Key? key,required this.showAppBar}) : super(key: key);

  final _formKey = GlobalKey<FormState>();

  late CustomerController customerController;
  @override
  Widget build(BuildContext context) {
    customerController =Provider.of(context);
    AppDataController appDataController =Provider.of(context);
    CartController cartController=Provider.of(context);
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    double widthSize=showAppBar?0.45:0.35;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: MediaQuery.of(context).size.width ,
          margin: EdgeInsets.symmetric(horizontal: size.width*0.01, vertical: size.height*0.01),
          decoration: BoxDecoration(border: Border.all(color: AppColors.purpleColor, width: 3),),
          child: Column(
            children: [
              Container(
                  height: size.height / 16,
                  width: double.infinity,
                  color: AppColors.purpleColor,
                  padding:  EdgeInsets.symmetric(horizontal: size.width*0.01),
                  child: Row(
                    children: [
                      Text(LocaleKeys.add_customer.tr(),
                          style: GoogleFonts.notoKufiArabic(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18)),
                    ],
                  )),
              SizedBox(height: size.height*0.01,),
              Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Container(
                    height: isOrientation?size.height/1.33:size.height/1.25,
                    color: Colors.white,
                    margin:EdgeInsets.all(size.width*0.00),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ARTitleWithField(title:LocaleKeys.name.tr(), controller:customerController.nameController,width: isOrientation?size.width*widthSize:size.width/2.3,mandatory:true),
                            ARTitleWithField(title:LocaleKeys.company.tr(), controller:customerController.companyNameController,width: isOrientation?size.width*widthSize:size.width/2.3,mandatory:false),
                          ],),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ARTitleWithField(title:"email", controller:customerController.companyEmailAddressController,width: isOrientation?size.width*widthSize:size.width/2.3,),
                            ARTitleWithField(title:LocaleKeys.phone.tr(), controller:customerController.companyPhoneNumberController,width: isOrientation?size.width*widthSize:size.width/2.3,),
                          ],),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ARTitleWithField(title:LocaleKeys.Tax_Number.tr(), controller:customerController.companyVatNoController,width: isOrientation?size.width*widthSize:size.width/2.3,),
                            ARTitleWithField(title:LocaleKeys.commercial_register.tr(), controller:customerController.companyCrNoController,width: isOrientation?size.width*widthSize:size.width/2.3,),
                          ],),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ARTitleWithField(title:LocaleKeys.Place_residence.tr(), controller:customerController.companyStateController,width: isOrientation?size.width*widthSize:size.width/2.3,),
                            ARTitleWithField(title:LocaleKeys.Country.tr(), controller:customerController.companyCountryController,width: isOrientation?size.width*widthSize:size.width/2.3,),
                          ],),
                        ARTitleWithField(title:LocaleKeys.code.tr(), controller:customerController.codeController,width: isOrientation?size.width*widthSize:size.width/2.3,),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            InkWell(
                              onTap: () async {
                                if (customerController.nameController.text != '') {
                                  if (!await customerController.nameFound()) {
                                    customerController.addCustomerToDb();
                                    customerController.getAllCustomer();
                                    customerController.restData();
                                    customerController.setCustomerWidget(
                                        CustomerListScreen(showAppBar: showAppBar,));
                                    ToastWidget.getToastModel(LocaleKeys.added.tr(), context);
                                  } else {
                                    ToastWidget.getToastModel(
                                        LocaleKeys.Name_used_before.tr(), context);

                                  }
                                }else {
                                  ToastWidget.getToastModel(
                                      LocaleKeys.empty_fields.tr(), context);
                                }
                              },
                              child: Container(
                                color: AppColors.purpleColor,
                                width: isOrientation?size.width/5:size.width/3,
                                alignment: Alignment.center,
                                padding: EdgeInsets.symmetric(vertical: size.height*0.02),
                                child: ARText(title:LocaleKeys.add.tr(), size: PSize.medium,),
                              ),
                            ),
                            InkWell(
                              onTap: () async {
                                Navigator.pop(context);
                              },
                              child: Container(
                                width: isOrientation?size.width/5:size.width/3,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.purpleColor,width: 2)
                                ),
                                padding: EdgeInsets.symmetric(vertical: size.height*0.02),
                                child: ARText(title:LocaleKeys.cancel.tr(), size: PSize.medium,fontColor: AppColors.purpleColor,),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
