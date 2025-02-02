import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:quroosh_menu/style/app_style.dart';
import 'package:quroosh_menu/view/widget/shared_components/image_widget.dart';
import 'package:flutter/material.dart';

class CustomBottomNavigation extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  CustomBottomNavigation({Key? key,this.currentIndex=3,required this.onTap}) : super(key: key);
  @override
  customBottomNavigation createState() => customBottomNavigation();
}
class customBottomNavigation extends State<CustomBottomNavigation> {
  customBottomNavigation({Key? key});
 late final NotchBottomBarController _controller = NotchBottomBarController(index: widget.currentIndex);

  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: ClipRRect(
        borderRadius:  BorderRadius.only(
            topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        child: AnimatedNotchBottomBar(
          notchBottomBarController: _controller,
          color: Colors.white,
          showLabel: true,
          textOverflow: TextOverflow.visible,
          maxLine: 1,
          bottomBarWidth: size.width,
          shadowElevation: 5,
          kBottomRadius: 28.0,
          notchColor: AppColors.purpleColor1,
          removeMargins: false,
          showShadow: true,
          durationInMilliSeconds: 300,
          itemLabelStyle: const TextStyle(fontSize: 15),
          elevation: 1,
          textDirection: TextDirection.rtl,
          bottomBarItems:  [
            BottomBarItem(
                activeItem:const customImageWidget(image: 'assets/app_icons/pending_ac.png',type: 2,radius: 0, width: 40,height: 40,colors: AppColors.whiteApp,),
                inActiveItem:const customImageWidget(image: 'assets/app_icons/pending.png',type: 2,radius: 0, width: 40,height: 40,colors: AppColors.cardBgLightColor,),
                itemLabel:"LocaleKeys.pending_orders.tr()"
            ),
            BottomBarItem(
                activeItem:const customImageWidget(image: 'assets/app_icons/tablepicnic.png',type: 2,radius: 0, width: 40,height: 40,colors: AppColors.whiteApp,),
                inActiveItem:const customImageWidget(image: 'assets/app_icons/table_picnic.png',type: 2,radius: 0, width: 40,height: 40,colors: AppColors.cardBgLightColor,),
                itemLabel:"LocaleKeys.Tables.tr()"
            ),
            BottomBarItem(
                activeItem:const customImageWidget(image: 'assets/app_icons/cart_ac.png',type: 2,radius: 0, width: 40,height: 40,colors: AppColors.whiteApp,),
                inActiveItem:const customImageWidget(image: 'assets/app_icons/cart.png',type: 2,radius: 0, width: 40,height: 40,colors: AppColors.cardBgLightColor,),
                itemLabel:"LocaleKeys.cart.tr()"
            ),
            BottomBarItem(
                activeItem:const customImageWidget(image: 'assets/app_icons/home_ac.png',type: 2,radius: 0, width: 40,height: 40,colors: AppColors.whiteApp,),
                inActiveItem:const customImageWidget(image: 'assets/app_icons/home.png',type: 2,radius: 0, width: 40,height: 40,colors: AppColors.cardBgLightColor,),
                itemLabel:"LocaleKeys.Home.tr()"
            ),
          ],
          onTap: widget.onTap,
          kIconSize: 24.0,
        ),
      ),
    );
  }
  void _handleNavigationChange(int index) {

  }
}

