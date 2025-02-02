import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';

class LoadingDialog extends StatelessWidget {



  late Size size;
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    return Container();
  }
}
loadingDialog() async{
  await EasyLoading.show(
    status: '',
    maskType: EasyLoadingMaskType.black,
  );
  print('EasyLoading show');
}
closeLoadingDialog() async{
  await EasyLoading.dismiss();
}
void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 500)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 138.0
    ..radius = 0.0
    ..progressWidth=0.2
    ..progressColor = AppColors.violet
    ..backgroundColor = Colors.transparent
    ..boxShadow = <BoxShadow>[]
    ..maskType=EasyLoadingMaskType.clear
    ..indicatorColor = AppColors.purpleColor
    ..textColor = Colors.white
    ..maskColor = AppColors.purpleColor2
    ..userInteractions = true
    ..dismissOnTap = true;
}
