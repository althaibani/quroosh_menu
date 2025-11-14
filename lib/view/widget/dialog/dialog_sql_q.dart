import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';



class DialogSqlQ  extends StatelessWidget {
  DialogSqlQ({Key? key}) : super(key: key);

  TextEditingController notController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    AppDataController appDataController=Provider.of(context);
    SqlServerController sqlServerController=Provider.of(context);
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
                  child: ARText(title: "استعلام",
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
                      controller: notController,
                      textInputType: TextInputType.text,
                      hintText: "",
                      contentPadding: EdgeInsets.zero,
                      textAlign: TextAlign.center,
                      maxLines: 5,
                      enabledInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      focuseInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey),
                        borderRadius: BorderRadius.circular(20),
                      )
                  ),)
            ),
            Expanded(flex: 2,
                child: Container(
                  color: AppColors.white,
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.025),
                  alignment: Alignment.center,
                  child: ARText(title: sqlServerController.queryData,
                    size: PSize.veryLarge,
                    maxLines: 10,
                    fontColor: AppColors.blackPrint,
                  ),)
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
                          if(notController.text!=""){
                            print("${notController.text} notController.text");
                            await sqlServerController.doInsert(notController.text,appDataController);
                          }
                        },
                        child: Container(
                          color: AppColors.purpleColor,
                          width: isOrientation?size.width/6:size.width/2.5,
                          alignment: Alignment.center,
                          child: ARText(title:"تنفيذ", size: PSize.medium,),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ));
  }

}

dialogSqlQ(BuildContext context) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogSqlQ());},
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: Duration(milliseconds: 500),
  );
}