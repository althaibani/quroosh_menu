import 'package:add_to_cart_animation/add_to_cart_icon.dart';
import 'package:quroosh_menu/view/screen/cart_screen/widget/mobile_widget.dart';
import 'package:quroosh_menu/view/screen/cart_screen/widget/tablet_widget.dart';
import 'package:quroosh_menu/view/screen/menu_screen/menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import '../../../responsive_layout.dart';


class CartScreen extends StatefulWidget {
  final bool payment;
  GlobalKey<CartIconKey>? cartKey;
   CartScreen({Key? key,this.payment=false,this.cartKey}) : super(key: key);
  @override
  cartScreen createState() => cartScreen();
}
class cartScreen extends State<CartScreen> {

  @override
  void initState() {
    // TODO: implement initState
    cartController=Provider.of(context,listen: false);
    appDataController=Provider.of(context,listen: false);
    ServerSocket socket = Provider.of(context,listen: false);
    cartController.getDept(appDataController,socket,isCart: true);
    super.initState();
  }

  late AppDataController appDataController;
  late ProductsController productsController;
  late CustomerController customerController;
  late CartController cartController;
  late Size size;
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    cartController=Provider.of(context);
    productsController=Provider.of(context);
    customerController=Provider.of(context);
    appDataController=Provider.of(context);
    return ResponsiveHelper(
      mobileScreen: MobileCartWidget(),
      tabletScreen: TabletCartWidget(payment: widget.payment,cartKey:widget.cartKey),
    );
  }

}

class CartMobileScreen extends StatelessWidget {
  GlobalKey<CartIconKey>? cartKey;
  CartMobileScreen({Key? key,this.cartKey}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return  ResponsiveLayout(
        mobileBody:  CartScreen(),
        tabletBody:  MenuScreen()
    );
  }
}
