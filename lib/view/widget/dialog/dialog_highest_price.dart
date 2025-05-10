import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';



class DialogHighestPrice  extends StatelessWidget {
  final int type;
  DialogHighestPrice({Key? key,required this.type}) : super(key: key);
  TextEditingController highestPriceController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    AppDataController appDataController=Provider.of(context);
    return SizedBox(
        width: isOrientation?size.width*0.45:size.height*0.6,
        height: isOrientation?size.height*0.4:size.height*0.6,
        child:Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      )
                  ),
                  width: double.infinity,
                  child: ARText(title: type==1?LocaleKeys.The_highest_price_item.tr():LocaleKeys.The_largest_value_invoice.tr(),
                    size: PSize.medium,
                    fontColor: AppColors.white,
                  ),
                )),
            Expanded(flex: 3,
                child: Container(
                  color: AppColors.white,
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                  alignment: Alignment.center,
                  child: ARTextField(
                      controller: highestPriceController,
                      hintText: type==1?appDataController.highestPriceItem.toString():appDataController.highestPriceInvoice.toString(),
                      contentPadding: EdgeInsets.zero,
                      textAlign: TextAlign.center,
                      textInputType: TextInputType.number,
                      inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                      enabledInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      focuseInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey),
                        borderRadius: BorderRadius.circular(20),
                      )                          ),)
            ),
            Expanded(flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: isOrientation?BorderRadius.only(
                        bottomLeft: Radius.circular(25),
                        bottomRight: Radius.circular(25),
                      ):BorderRadius.circular(0)
                  ),
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () async {
                          if(highestPriceController.text!=""){
                            appDataController.setHighestPrice(value:double.parse(highestPriceController.text),
                            type: type);
                          }
                          Navigator.pop(context);
                        },
                        child: Container(
                          color: AppColors.purpleColor,
                          width: isOrientation?size.width/6:size.width/2.5,
                          alignment: Alignment.center,
                          child: ARText(title:LocaleKeys.ok.tr(), size: PSize.medium,),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: isOrientation?size.width/6:size.width/2.5,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              border: Border.all(color: AppColors.purpleColor,width: 2)
                          ),
                          child: ARText(title:LocaleKeys.cancel.tr(), size: PSize.medium,fontColor: AppColors.purpleColor,),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ));
  }

}

dialogHighestPrice(BuildContext context,int type) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogHighestPrice(type:type ,));},
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: Duration(milliseconds: 500),
  ):showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
              top: Radius.circular(100.0))),
      context: context,
      isScrollControlled: true,
      builder: (context) =>
          SingleChildScrollView(
            child: DialogHighestPrice(type:type),
          )
  );
}