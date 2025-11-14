import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../responsive_layout.dart';
import '../../widget/dialog/dailog_attention.dart';
import '../../widget/dialog/dialog_company_name.dart';
import '../menu_screen/menu_screen.dart';
import '../sync_screen/my_progress.dart';
import '../sync_screen/sync_screen.dart';
import 'package:flutter/material.dart';




class LoginScreen extends StatefulWidget {

  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey1 = GlobalKey<FormState>();
  final _key1 = GlobalKey<FormState>();
  bool obscureText = true;
  late AppDataController appDataController;
  late DatabaseSyncController databaseSyncController;
  late Size size;
  late bool isOrientation ;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      appDataController=Provider.of(context,listen: false);
      databaseSyncController=Provider.of(context,listen: false);
    });
    }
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
    focusNode.dispose();
    super.dispose();
  }
  FocusNode focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    appDataController=Provider.of(context);
    databaseSyncController=Provider.of(context);
    return ResponsiveLayout(
      mobileBody:mobileBody(),
      tabletBody:tabletBody() ,
    );
  }
  tabletBody(){
    return Scaffold(
        backgroundColor: Theme.of(context).cardColor,
        body: SingleChildScrollView(
        child: SizedBox(
          height: size.height,
          width: size.width,
          child:Row(
            children: [
              Container(
                  width: size.width / 2,
                  height: size.height ,
                  padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.02,
                    horizontal:  size.width* 0.03,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15.0),
                      topRight: Radius.circular(15.0),
                      bottomLeft: Radius.circular(15.0),
                      bottomRight: Radius.circular(15.0),
                    ),
                  ),
                  child:  Form(
                    key: _formKey1,
                    child:Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(height: size.height*0.07,),
                        SizedBox(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              ARText(title:'${LocaleKeys.Hello.tr()} !'  ,size: PSize.veryVeryVeryLarge,fontColor: AppColors.blackPrint,),
                              ARText(title:LocaleKeys.welcome_back.tr() ,size: PSize.veryVeryVeryLarge,fontColor: AppColors.blackPrint,),
                            ],
                          ),
                        ),
                        Spacer(),
                        appDataController.firstTimeLogin?ARTitleWithField(
                          title: LocaleKeys.company.tr(),
                          textAlign: TextAlign.start,
                          width: size.width,
                          icons: Icons.account_balance_outlined,
                          color: AppColors.white,
                          iconsPressed: (){
                          },
                          controller: databaseSyncController.companyController,
                          hintText: LocaleKeys.company.tr(),
                        ):Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: (){
                                dialogCompanyName(context);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    gradient: AppColors.appGradient(),
                                    borderRadius: BorderRadius.circular(50)
                                ),
                                margin: EdgeInsets.symmetric(horizontal: 20),
                                padding: EdgeInsets.all(10),
                                child: Icon(Icons.cached_outlined,color:AppColors.white ,),
                              ),
                            ),
                          ],),
                        ARTitleWithField(
                          title: LocaleKeys.user_name.tr(),
                          width: size.width,
                          color: AppColors.white,
                          icons: Icons.boy,
                          textAlign: TextAlign.start,
                          iconsPressed: (){
                          },
                          controller: databaseSyncController.userNameController,
                          hintText: LocaleKeys.user_name.tr(),
                        ),
                        ARTitleWithField(
                          title: LocaleKeys.password.tr(),
                          width: size.width,
                          color: AppColors.white,
                          textAlign: TextAlign.start,
                          icons: passvas?Icons.visibility_off:Icons.remove_red_eye_outlined,
                          iconsPressed: (){
                            setState(() {
                              passvas = !passvas;
                            });
                          },
                          controller: databaseSyncController.passwordController,
                          hintText: LocaleKeys.password.tr(),
                        ),
                        _forgotPassword(size, isOrientation),
                        Spacer(),
                        InkWell(onTap: () async {
                          await loginOnTap();
                        }, child: Transform(
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.001) // Add perspective
                            ..rotateX(0.0) // Rotate around the X axis
                            ..rotateY(0.0), // Rotate around the Y axis
                          child:Container(
                              width: size.width * 0.6,
                              height: size.height * 0.07,
                              alignment: Alignment.center,
                              margin: EdgeInsets.symmetric(
                                  horizontal: size.width * 0.0),
                              decoration: BoxDecoration(
                                gradient: AppColors.appGradient(),
                                borderRadius: BorderRadius.circular(50),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 10,
                                    spreadRadius: 1,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child:ARText(title: LocaleKeys.Login.tr()  ,size: PSize.small,fontColor: AppColors.white,)
                          ),
                        )),
                        Spacer(),

                      ],
                    ),
                  )),

              SizedBox(
                height: size.height,
                width: size.width/2,
                child: Stack(
                  fit: StackFit.passthrough,
                  children: [
                    Positioned(top: 0, left: 0, child:
                    ClipPath(
                      clipper: OvalRightBorderClipper(),
                      clipBehavior: Clip.hardEdge,
                      child: Container(
                        height: size.height,
                        width: size.width/2.2,
                        decoration: BoxDecoration(
                          gradient: AppColors.appGradient(),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                customImageWidget(image: "assets/app_icons/coffee_cup.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                customImageWidget(image: "assets/app_icons/fried_chicken.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                customImageWidget(image: "assets/app_icons/kebab.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                              ],),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                SizedBox(width: 35,),
                                customImageWidget(image: "assets/app_icons/fast_food.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                Spacer(),
                                customImageWidget(image: "assets/app_icons/cutlery.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                Spacer(),
                                customImageWidget(image: "assets/app_icons/shawarma.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                SizedBox(width: 25,),
                              ],),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Spacer(),
                                customImageWidget(image: "assets/app_icons/kebab.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                Spacer(),
                                customImageWidget(image: "assets/app_icons/coffee_cup.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                Spacer(),
                                customImageWidget(image: "assets/app_icons/pizza.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                Spacer(),
                              ],),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                customImageWidget(image: "assets/app_icons/pizza.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                customImageWidget(image: "assets/app_icons/chinese-food.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                customImageWidget(image: "assets/app_icons/table_picnic.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                customImageWidget(image: "assets/app_icons/tray.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                              ],),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                customImageWidget(image: "assets/app_icons/coffee_cup.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                customImageWidget(image: "assets/app_icons/fried_chicken.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                customImageWidget(image: "assets/app_icons/kebab.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                              ],),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                SizedBox(width: 35,),
                                customImageWidget(image: "assets/app_icons/cutlery.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                Spacer(),
                                customImageWidget(image: "assets/app_icons/shawarma.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                Spacer(),
                                customImageWidget(image: "assets/app_icons/fast_food.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                SizedBox(width: 25,),
                              ],),
                          ],
                        ),
                      ),
                    )
                    ),                  ],),
              ),
            ],
          )
        )));
  }
  mobileBody(){
    return Scaffold(
                backgroundColor: Theme.of(context).cardColor,
                body: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(height: size.height/3,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: AppColors.appGradient(),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              SizedBox(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  customImageWidget(image: "assets/app_icons/coffee_cup.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  customImageWidget(image: "assets/app_icons/fried_chicken.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  customImageWidget(image: "assets/app_icons/kebab.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                ],),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Spacer(),
                                  customImageWidget(image: "assets/app_icons/kebab.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  Spacer(),
                                  customImageWidget(image: "assets/app_icons/coffee_cup.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  Spacer(),
                                  customImageWidget(image: "assets/app_icons/pizza.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  Spacer(),
                                ],),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  customImageWidget(image: "assets/app_icons/pizza.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  customImageWidget(image: "assets/app_icons/chinese-food.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  customImageWidget(image: "assets/app_icons/table_picnic.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  customImageWidget(image: "assets/app_icons/tray.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                ],),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  SizedBox(width: 15,),
                                  customImageWidget(image: "assets/app_icons/cutlery.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  Spacer(),
                                  customImageWidget(image: "assets/app_icons/shawarma.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  Spacer(),
                                  customImageWidget(image: "assets/app_icons/fast_food.png", width: 50, height: 50, type: 2, radius: 0,colors: AppColors.white,),
                                  SizedBox(width: 15,),
                                ],),
                            ],
                          ),
                        ),),
                      SizedBox(height: size.height-size.height/3,child: Container(
                          width: size.width / 1.1,
                          height: size.height * 0.55,
                          padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.02
                          ),
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15.0),
                              topRight: Radius.circular(15.0),
                              bottomLeft: Radius.circular(15.0),
                              bottomRight: Radius.circular(15.0),
                            ),
                          ),
                          child:  Form(
                            key: _formKey1,
                            child:Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: [
                                      ARText(title:'${LocaleKeys.Hello.tr()} !'  ,size: PSize.large,fontColor: AppColors.blackPrint,),
                                      ARText(title:LocaleKeys.welcome_back.tr() ,size: PSize.large,fontColor: AppColors.blackPrint,),
                                    ],
                                  ),
                                ),
                                Spacer(),
                                appDataController.firstTimeLogin?ARTitleWithField(
                                  title: LocaleKeys.company.tr(),
                                  textAlign: TextAlign.start,
                                  width: size.width,
                                  icons: Icons.account_balance_outlined,
                                  color: AppColors.white,
                                  iconsPressed: (){
                                  },
                                  controller: databaseSyncController.companyController,
                                  hintText: LocaleKeys.company.tr(),
                                ):Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: (){
                                        dialogCompanyName(context);
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                            gradient: AppColors.appGradient(),
                                            borderRadius: BorderRadius.circular(50)
                                        ),
                                        margin: EdgeInsets.symmetric(horizontal: 20),
                                        padding: EdgeInsets.all(10),
                                        child: Icon(Icons.cached_outlined,color:AppColors.white ,),
                                      ),
                                    ),
                                  ],),
                                ARTitleWithField(
                                  title: LocaleKeys.user_name.tr(),
                                  width: size.width,
                                  color: AppColors.white,
                                  icons: Icons.boy,
                                  textAlign: TextAlign.start,
                                  iconsPressed: (){
                                  },
                                  controller: databaseSyncController.userNameController,
                                  hintText: LocaleKeys.user_name.tr(),
                                ),
                                ARTitleWithField(
                                  title: LocaleKeys.password.tr(),
                                  width: size.width,
                                  color: AppColors.white,
                                  textAlign: TextAlign.start,
                                  icons: passvas?Icons.visibility_off:Icons.remove_red_eye_outlined,
                                  iconsPressed: (){
                                    setState(() {
                                      passvas = !passvas;
                                    });
                                  },
                                  controller: databaseSyncController.passwordController,
                                  hintText: LocaleKeys.password.tr(),
                                ),
                                _forgotPassword(size, isOrientation),
                                Spacer(),
                                InkWell(onTap: () async {
                                  await loginOnTap();
                                }, child: Transform(
                                  transform: Matrix4.identity()
                                    ..setEntry(3, 2, 0.001) // Add perspective
                                    ..rotateX(0.0) // Rotate around the X axis
                                    ..rotateY(0.0), // Rotate around the Y axis
                                  child:Container(
                                      width: size.width * 0.6,
                                      height: size.height * 0.07,
                                      alignment: Alignment.center,
                                      margin: EdgeInsets.symmetric(
                                          horizontal: size.width * 0.0),
                                      decoration: BoxDecoration(
                                        gradient: AppColors.appGradient(),
                                        borderRadius: BorderRadius.circular(50),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.3),
                                            blurRadius: 10,
                                            spreadRadius: 1,
                                            offset: Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child:ARText(title: LocaleKeys.Login.tr()  ,size: PSize.small,fontColor: AppColors.white,)
                                  ),
                                )),
                                Spacer(),

                              ],
                            ),
                          )))
                    ],),
                ));
  }
  Future<void> loginOnTap()async{
   try{
    UserLoginController user=UserLoginController();
    if (databaseSyncController.userNameController.text =="pos" && databaseSyncController.passwordController.text =="pos12345") {
      synchronizationDialog(context);
    }
    else if (databaseSyncController.userNameController.text !="" && databaseSyncController.passwordController.text !="") {
        showProgress(context);
        await user.getUserData(
            company:databaseSyncController.companyController.text.toString(),
            user:databaseSyncController.userNameController.text.toString(),
            pass:databaseSyncController.passwordController.text.toString(),
            appDataController:appDataController,
            databaseSyncController:databaseSyncController,
            first: appDataController.firstTimeLogin).then((value) {
          print("$value value");
          if(value==1){
            Navigator.pop(context);
            context.go('/OrderTypeScreen');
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
          }else if(value==6){
            Navigator.pop(context);
            ToastWidget.getToastModel(LocaleKeys.Your_account_closed.tr(), context);
          }
        });
      }else {
        ToastWidget.getToastModel(LocaleKeys.empty_fields.tr(), context);
      }
   }catch(e){
     ToastWidget.getToastModel(e.toString(), context);
     print("$e");
   }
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

  Widget _forgotPassword(size, isOrientation) {
    return Container(
      width: size.width * 0.8,
      margin: EdgeInsets.symmetric(
          horizontal: size.width * 0.011, vertical: size.height * 0.01),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ARText(title: 'نسيت الباسورد؟',  size: PSize.small,fontColor: AppColors.purpleColor2,),
          ARText(title: 'Forgot Password?',  size: PSize.small,fontColor: AppColors.purpleColor2,)

        ],
      ),
    );
  }
}

