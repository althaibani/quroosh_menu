import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../controller/helper/core_export.dart';

class TopMenuWidget extends StatelessWidget {
  TopMenuWidget({this.title,this.hideMENU=false,this.hideIcon=false,this.isCart=false,
    this.hideMenu=true,
  required this.onTap});
  final String? title;
  final bool hideMENU;
  final bool hideIcon;
  final bool hideMenu;
  final bool isCart;
  final GestureTapCallback onTap;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    AppDataController appDataController=Provider.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(height: hideMENU&&hideIcon&&!isOrientation?2:10,),
        Row(
          mainAxisAlignment:MainAxisAlignment.end,
          children: [
            hideMenu?Container():!appDataController.menuOpen?InkWell(
              onTap:(){
                appDataController.setMenuOpen(true);
              },
              child: Container(
                  width: isOrientation?size.width*0.1:size.width*0.15,
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      color: AppColors.purpleColor1,
                      border: Border.all(color: AppColors.whiteApp),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        bottomLeft: Radius.circular(25),
                      )
                  ),
                  child: Icon(Icons.menu,
                    color: AppColors.white,
                    size: 30,
                  )
              ),
            ):Container(),
            title!=null&&isCart?Padding(padding: EdgeInsets.symmetric(horizontal: 15),
            child: ARText(title:title!,
              fontColor: AppColors.purpleColor1,
              fontWeight: FontWeight.bold,
              size: PSize.veryVeryLarge,),):Container(),
            hideMENU?Spacer():Container(
              width: size.width*0.3,
              padding: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.purpleColor3,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),

                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ARText(title: "MENU",fontColor: AppColors.white,size: PSize.veryLarge,),
                  SizedBox(width: 5,),
                  Icon(Icons.menu,
                    color: AppColors.white,
                    size: 30,
                  )
                ],
              ),
            ),
            hideIcon?Container():InkWell(
              onTap:onTap,
              child: Container(
                  width: isOrientation?size.width*0.1:size.width*0.15,
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      color: AppColors.secondlyColor,
                      border: Border.all(color: AppColors.whiteApp),
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(25),
                        bottomRight: Radius.circular(25),
                      )
                  ),
                  child: Icon(Icons.arrow_back_ios,
                    color: AppColors.white,
                    size: 30,
                  )
              ),
            ),
          ],
        ),
        title!=null&&!isCart?ARText(title:title!,
          fontColor: AppColors.purpleColor1,
          size: PSize.veryVeryLarge,
          fontWeight: FontWeight.bold,
        ):Container(),
      ],
    );
  }
}