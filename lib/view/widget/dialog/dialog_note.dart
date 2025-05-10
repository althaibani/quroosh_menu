import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';



class DialogNote  extends StatelessWidget {
  final bool product;
   DialogNote({Key? key,this.product=false}) : super(key: key);

  TextEditingController notController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    CartController cartController=Provider.of(context);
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
                  child: ARText(title: LocaleKeys.note.tr(),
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
                      controller: product?notController:
                      cartController.notController,
                      textInputType: TextInputType.text,
                      hintText: "",
                      contentPadding: EdgeInsets.zero,
                      textAlign: TextAlign.center,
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
                          if(product){
                            cartController.setProductNote(notController.text);
                          }else{
                            cartController.setNote();
                          }
                          Navigator.pop(context);
                        },
                        child: Container(
                          color: AppColors.purpleColor,
                          width: isOrientation?size.width/6:size.width/2.5,
                          alignment: Alignment.center,
                          child: ARText(title:LocaleKeys.add.tr(), size: PSize.medium,),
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

dialogNote(BuildContext context,{bool product=false}) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogNote(product:product));},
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
            child: DialogNote(product:product),
          )
  );
}