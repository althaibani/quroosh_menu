import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';

class ListItemWidget extends StatelessWidget {
  final String? api;
  final String? id;
  final String title1;
  final String? title2;
  final String? title3;
  final String? title4;
  final String? title5;
  final Widget? widget;
  const ListItemWidget(
      {Key? key,
        this.id,
        this.api,
        required this.title1,
        this.title2,
        this.title3,
         this.title4,
        this.title5,
        this.widget
      })
      : super(
    key: key,
  );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          elevation: 2,
          surfaceTintColor: AppColors.white,
          child:
          Container(
            margin: EdgeInsets.symmetric(vertical: size.height*0.01,horizontal: size.width*0.01),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                id!=null?Expanded(flex:1,child:Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 15),
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      gradient: api.toString()=="1"?AppColors.settingGradient():AppColors.appGradient(),
                    ),
                    child:ARText(title: id!,
                      size: PSize.small,
                      mainAxisAlignment:MainAxisAlignment.center,
                      fontColor: AppColors.white,
                    )
                )
                ],)):Container(),
                Expanded(flex:1,child:ARText(title: title1,
                  size: PSize.small,
                  mainAxisAlignment:MainAxisAlignment.center,
                  fontColor: AppColors.black,
                )),
                title2!=null?Expanded(flex:1,child:ARText(title: title2!,
                  size: PSize.small,
                  mainAxisAlignment:MainAxisAlignment.center,
                  fontColor: AppColors.black,
                )):Container(),
                title3!=null?Expanded(flex:1,child:ARText(title: title3!,
                  size: PSize.small,
                  mainAxisAlignment:MainAxisAlignment.center,
                  fontColor: AppColors.black,
                )):Container(),
                title4!=null?Expanded(flex:1,child:ARText(title: title4!,
                  size: PSize.small,
                  mainAxisAlignment:MainAxisAlignment.center,
                  fontColor: AppColors.black,
                )):Container(),
                title5!=null?Expanded(flex:1,child:ARText(title: title5!,
                  size: PSize.small,
                  mainAxisAlignment:MainAxisAlignment.center,
                  fontColor: AppColors.black,
                )):Container(),
                widget??Container()
              ],
            ),
          )
    );
  }
}
