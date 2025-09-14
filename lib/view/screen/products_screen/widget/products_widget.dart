import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/view/screen/products_screen/widget/producta_item_animation.dart';
import 'package:quroosh_menu/view/screen/categories_screen/widget/categories_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class ProductsWidget extends StatefulWidget {
  final bool allProducts;
  final bool isTab;
  const ProductsWidget({Key? key, required this.allProducts,this.isTab=false}) : super(key: key);
  @override
  productsWidget createState() => productsWidget();
}

class productsWidget extends State<ProductsWidget>{

  ScrollController productsScroll = ScrollController();
  @override
  void initState() {
    super.initState();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        productsController=Provider.of(context,listen: false);
        AppDataController appDataController=Provider.of(context,listen: false);
        productsScroll.addListener(() async {
          if (productsScroll.position.maxScrollExtent == productsScroll.position.pixels) {
            if(productsController.productsList.length>=100){
            productsController.fetchProductsData(appDataController,productsController.offsetP,productsController.categories.id,allProducts: widget.allProducts);
          }}
        });
      });
  }


  late Size size;
  late ProductsController productsController;
  @override
  Widget build(BuildContext context) {
    productsController=Provider.of(context);
    size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;

    return productsController.productsList.isNotEmpty ? GridView.builder(
        itemCount: productsController.productsList.length,
        padding: EdgeInsets.zero,
        controller: productsScroll,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: widget.isTab?isOrientation?4:3:2,
            mainAxisSpacing: size.height * 0.01,
            childAspectRatio: isOrientation ? size.width /
                (size.height / 0.5) : widget.isTab?size.width /
                (size.height / 1.2):size.width /
                (size.height / 1.7),
            crossAxisSpacing: size.width * 0.03),
        itemBuilder: (context, index) {
          if (index == productsController.productsList.length+1) {
            return productsController.loadingP
                ? const SizedBox(
              height: 200,
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                ),
              ),
            )
                : Container();
          }
          return ProductsItemWidgetAnim(

            index:index,
              product: productsController.productsList[index],
          );
        }) :
    Container(
      height: size.height,
      width: size.width,
      alignment: Alignment.center,
      child: ARText(title: LocaleKeys.No_results_found.tr(),
        size: PSize.medium,
        fontColor: AppColors.black,
      ),

    );
  }
}