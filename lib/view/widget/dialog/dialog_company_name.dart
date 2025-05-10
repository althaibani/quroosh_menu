import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../screen/sync_screen/my_progress.dart';


class DialogCompanyName extends StatefulWidget {

  const DialogCompanyName({Key? key}) : super(key: key);

  @override
  _DialogCompanyName createState() => _DialogCompanyName();
}

class _DialogCompanyName extends State<DialogCompanyName> {

  late bool isOrientation;
  late Size size ;
  late DatabaseSyncController databaseSyncController;
  late AppDataController appDataController ;
  bool passvas = true;
  FocusNode focus1 = FocusNode();
  FocusNode focus2 = FocusNode();
  FocusNode focus3 = FocusNode();
  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    focus1.dispose();
    focus2.dispose();
    focus3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    databaseSyncController=Provider.of(context);
    appDataController=Provider.of(context);
    return SizedBox(
      height: size.height*0.6,
      width:  isOrientation?size.width*0.5:size.width*0.8,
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
                  child: ARText(title: "الرجاء إدخال بيانات الحساب لكي يتم اعاده مزامنة جميع بياناتك",
                    size: PSize.medium,
                    maxLines: 3,
                    fontColor: AppColors.white,
                  ),
                )),
            Expanded(flex: 4,
                child: Container(
                  margin: EdgeInsets.symmetric(
                      horizontal: size.width * 0.001),
                  alignment: Alignment.center,
                  color: AppColors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildTextField(context, size, LocaleKeys.company.tr(), Icons.account_balance_outlined ,databaseSyncController.companyController, false, isOrientation,focus3),
                      _buildTextField(context, size, LocaleKeys.user_name.tr(), Icons.boy ,databaseSyncController.userNameController, false, isOrientation,focus1),
                      _buildTextField(context, size, LocaleKeys.password.tr(), passvas?Icons.visibility_off:Icons.remove_red_eye_outlined ,databaseSyncController.passwordController, passvas, isOrientation,focus2),
                    ],
                  )
                  ,)),
            Expanded(flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(25),
                        bottomRight: Radius.circular(25),
                      )
                  ),
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () async {
                          loginOnTap();
                        },
                        child: Container(
                          color: AppColors.purpleColor,
                          width: isOrientation?size.width/5:size.width/3,
                          alignment: Alignment.center,
                          child: ARText(title:LocaleKeys.ok.tr(), size: PSize.medium,),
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
                          child: ARText(title:LocaleKeys.cancel.tr(), size: PSize.medium,fontColor: AppColors.purpleColor,),
                        ),
                      ),
                    ],
                  ),
                )),
          ]),
    );
  }
  Widget _buildTextField(context, size, hint,IconData myIcon, textcontrol, obscuretext,isOrientation,focus) {
    return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
        ),
        width: size.width * 0.9,
        child: Container(
          alignment: Alignment.center,
          height: size.height * 0.08,
          width: size.width * 0.7,
          margin: EdgeInsets.symmetric(horizontal: size.width * 0.01),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(50),
          ),
          child: TextFormField(
            controller: textcontrol,
            obscureText: obscuretext,
            focusNode: focus,
            onTap: () {
            },
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleSmall,
            keyboardType: hint == LocaleKeys.user_name.tr() ? TextInputType
                .visiblePassword : TextInputType.emailAddress,
            textInputAction:  TextInputAction.next,

            decoration: InputDecoration(
                isDense: true,
                hoverColor:Theme.of(context).primaryColor,
                floatingLabelAlignment:FloatingLabelAlignment.start,
                label: Text(
                  hint,
                  style: isOrientation?Theme.of(context).textTheme.titleSmall:Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,

                ),
                border: const OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                    vertical: isOrientation ? size.height * 0.02 : size.width *
                        0.05,horizontal:isOrientation ? size.width * 0.02 : size.width *
                    0.05 ),
                suffixIcon: IconButton(
                  alignment: Alignment.center,
                  onPressed: () {
                    if (hint != LocaleKeys.user_name.tr()) {
                      setState(() {
                        passvas = !passvas;
                      });
                    }
                  },
                  icon: Icon(myIcon,
                    color: Theme.of(context).primaryColor,
                    size: size.height * 0.035,
                  ),
                ),
                hintStyle: isOrientation?Theme.of(context).textTheme.titleSmall:Theme.of(context).textTheme.titleMedium,
                enabledBorder: OutlineInputBorder(
                  borderSide:  BorderSide(
                      width: 1,
                      color: AppColors.purpleColor
                  ),
                  borderRadius: BorderRadius.circular(50),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide:  BorderSide(
                      width: 1,
                      color:AppColors.violet11
                  ),
                  borderRadius: BorderRadius.circular(50),
                )
            ),
          ),
        )
    );
  }
  Future<void> loginOnTap()async{
    try{
      UserLoginController user=UserLoginController();
      if (databaseSyncController.userNameController.text !="" && databaseSyncController.passwordController.text !="") {
        showProgress(context);
        await user.getUserData(company:databaseSyncController.companyController.text.toString(),
            user:databaseSyncController.userNameController.text.toString(),
            pass:databaseSyncController.passwordController.text.toString(),
            appDataController:appDataController,
            databaseSyncController:databaseSyncController,
            first: true).then((value) {
          if(value==1){
            Navigator.pop(context);
            Navigator.pop(context);
            context.go('/MenuScreen');
          }else if(value==2){
            Navigator.pop(context);
            ToastWidget.getToastModel(LocaleKeys.invalid_api_key.tr(), context);
          }else if(value==3){
            Navigator.pop(context);
            ToastWidget.getToastModel(LocaleKeys.wifi_wrong.tr(), context);
          }else if(value==4){
            Navigator.pop(context);
            ToastWidget.getToastModel(LocaleKeys.Please_login_user_admin.tr(), context);
          }else if(value==5){
            Navigator.pop(context);
            ToastWidget.getToastModel(LocaleKeys.wrong_username_or_password.tr(), context);
          }
        });
      }else {
        Navigator.pop(context);
        ToastWidget.getToastModel(LocaleKeys.empty_fields.tr(), context);
      }
    }catch(e){
      ToastWidget.getToastModel(e.toString(), context);
      print("$e");
    }
  }

}
dialogCompanyName(BuildContext context) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child:DialogCompanyName());
    },
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 500),
  );
}