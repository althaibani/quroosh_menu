import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/view/screen/products_screen/widget/products_widget.dart';
import 'package:quroosh_menu/view/screen/products_screen/widget/promo_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/view/widget/shared_components/search_widget.dart';
import '../categories_screen/widget/categories_mune_widget.dart';



class ProductsScreen extends StatefulWidget {
  const ProductsScreen({Key? key}) : super(key: key);

  @override
  productsScreen createState() => productsScreen();
}

class productsScreen extends State<ProductsScreen> {

  bool isExist = false;


  late Size size;
  late CartController cartController;
  late AppDataController appDataController;
  late ProductsController productsController;
  late CustomerController customerController;
  late bool isOrientation;
  @override
  Widget build(BuildContext context) {
    cartController=Provider.of(context);
    productsController=Provider.of(context);
    appDataController=Provider.of(context);
    customerController=Provider.of(context);
    size = MediaQuery.of(context).size;
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return ResponsiveHelper(
      mobileScreen: mobileScreen(),
      tabletScreen: tabletScreen(),
    );

  }


  Widget tabletScreen() {
    return Scaffold(
      appBar: customAooBare(context:context,title:productsController.indexColorsTab==2?LocaleKeys.promotions.tr():LocaleKeys.products.tr(),hideIcon: true,onTap:()async{
        if(Navigator.canPop(context)){
          Navigator.pop(context);
        }else{
          context.go("/MenuScreen");
        }
      }),
      //backgroundColor: Constants.white,
      body: Stack(
        children: [
          Row(
            children: [
              Expanded(flex: 1,child: CategoriesMenuWidget()),
              Expanded(flex:isOrientation?7:4,child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search,
                        size: 40,
                        color: Colors.grey.shade800,),
                      SearchWidget(
                        onChanged: (value) {
                          productsController.productsFilter(
                              value, appDataController);
                        },
                        controller: productsController.filterController,
                        width: size.width / 1.5,
                      ),
                    ],
                  ),

                  Expanded(child: ProductsWidget(allProducts: false,isTab:true))
                ],
              )),
            ],
          ),
          Positioned(
              top: 20,
              child: SizedBox(
                width: size.width,
                child:TopMenuWidget(hideMENU: true,hideMenu: false,onTap:  (){
                  Navigator.pop(context);
                },),
              )),

        ],
      ),
    );
  }
  Widget mobileScreen() {
    return Scaffold(
        appBar: customAooBare(context:context,title:productsController.categories.name.toString(),onTap:()async{
          if(Navigator.canPop(context)){
            Navigator.pop(context);
          }else{
            context.go("/MenuScreen");
          }
        }),
        //backgroundColor: Constants.white,
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                    Icon(
                      Icons.search,
                      size: size.width * 0.07,
                      color: Colors.grey.shade800,),
                SearchWidget(
                  onChanged: (value) {
                    productsController.productsFilter(
                        value, appDataController);
                  },
                  controller: productsController.filterController,
                  width: size.width / 1.2,
                ),
              ],
            ),
            Expanded(flex:10,child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10)
            ,child: productsController.indexColorsTab==2?PromoWidget():ProductsWidget(allProducts: false,),))
          ],
        ),
    );
  }



  topItemBar(bool isIcon,String title,String image,onTap,int index){
    return InkWell(onTap:onTap, child: Container(
        padding: EdgeInsets.symmetric(vertical: size.height*0.01),
        margin: EdgeInsets.symmetric(horizontal: size.width*0.003),
        height: size.height*0.05,
        color: index==productsController.indexColorsTab?Colors.blueAccent:Colors.white,
        child:Container(
            padding: EdgeInsets.symmetric(horizontal: size.width*0.01),
            child: Row(
              children: [
                ARText(title: title,
                  size: PSize.medium,
                  fontColor: index==productsController.indexColorsTab?Colors.white:Colors.blueAccent,
                ),
                isIcon?Image(image: AssetImage(image)):Container()
              ],
            )
        )));
  }

}