import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:awesome_bottom_bar/widgets/inspired/inspired.dart';
import 'package:flutter/material.dart';
import 'package:awesome_bottom_bar/awesome_bottom_bar.dart';
import 'package:provider/provider.dart';

const List<TabItem> items = [
  TabItem(
    icon: Icons.home,
    // title: 'Home',
  ),
  TabItem(
    icon: Icons.search_sharp,
    title: 'Shop',
  ),
  TabItem(
    icon: Icons.favorite_border,
    title: 'Wishlist',
  ),
  TabItem(
    icon: Icons.shopping_cart_outlined,
    title: 'Cart',
  ),
  TabItem(
    icon: Icons.account_box,
    title: 'profile',
  ),
];


class CustomBottomItem extends StatefulWidget {
  CustomBottomItem({Key? key,this.currentIndex=3,required this.onTap}) : super(key: key);
  final int currentIndex;
  final ValueChanged<int> onTap;


  @override
  customBottomItem createState() => customBottomItem();
}

class customBottomItem extends State<CustomBottomItem> {
  int visit = 0;
  double height = 30;
  Color colorSelect =const Color(0XFF0686F8);
  Color color = const Color(0XFF7AC0FF);
  Color color2 = const Color(0XFF96B1FD);
  Color bgColor = const  Color(0XFF1752FE);
  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    CartController cartController = Provider.of(context);
    AppDataController appDataController = Provider.of(context);
    return ClipRRect(
      borderRadius:  BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.transparent
        ),
        child: BottomBarInspiredOutside(
          items:  [
            TabItem(
                icon:Icons.home,
                title:LocaleKeys.Home.tr()
            ),
            TabItem(
                icon:Icons.add_shopping_cart_sharp,
                title:LocaleKeys.cart.tr(),
                count:cartController.saleItemsList.isEmpty?Container():
                Container(
                  decoration:  BoxDecoration(shape:BoxShape.circle,color:Theme.of(context).primaryColor),
                  padding: EdgeInsets.all(5),
                  margin: EdgeInsets.only(bottom: 5,left: 4,right: 4),
                  child: ARText(title:cartController.saleItemsList.length.toString(),
                      size: PSize.small,fontColor:AppColors.white),
                )
            ),
            TabItem(
                icon:Icons.table_bar_outlined,
                title:LocaleKeys.Tables.tr()
            ),
            TabItem(
                icon:Icons.radar_outlined,
                title:LocaleKeys.pending_orders.tr()
            ),
          ],
          backgroundColor: AppColors.white,
          color: AppColors.purpleColor1,
          colorSelected: AppColors.white,
          isAnimated: true,
          indexSelected: widget.currentIndex,
          height: isOrientation?42:45,
          onTap: widget.onTap,
          animated: false,
          top: -15,
          pad: 0,
          radius: 5,
          itemStyle: ItemStyle.circle,
          chipStyle:const ChipStyle(
              notchSmoothness: NotchSmoothness.defaultEdge,
              background: AppColors.purpleColor1
          ),
        ),
      ),
    );
  }
}