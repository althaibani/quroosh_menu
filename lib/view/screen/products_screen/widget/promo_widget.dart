import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/view/screen/products_screen/widget/promo_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dialog_add_promo.dart';



class PromoWidget extends StatefulWidget {

  @override
  promoWidget createState() => promoWidget();
}

class promoWidget extends State<PromoWidget> {
  ScrollController promoScroll = ScrollController();

  late Size size;
  late CartController cartController;
  late AppDataController appDataController;
  late ProductsController productsController;
  @override
  Widget build(BuildContext context) {
    cartController=Provider.of(context);
    productsController=Provider.of(context);
    appDataController=Provider.of(context);
    size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return productsController.promoList.isNotEmpty ? GridView.builder(
        itemCount: productsController.promoList.length,
        padding: EdgeInsets.zero,
        controller: promoScroll,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isOrientation?5:2,
            mainAxisSpacing: size.height * 0.01,
            childAspectRatio: isOrientation ? productsController.hideImage?size.width /
                (size.height / 0.99):size.width /
                (size.height / 0.5) : productsController.hideImage?size.width /
                (size.height / 3):size.width /
                (size.height / 1.67),
            crossAxisSpacing: size.width * 0.003),
        itemBuilder: (context, index) {
          if (index == productsController.promoList.length+1) {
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
          return PromoItemWidget(
              image: productsController.promoList[index].promo_image,
              name: productsController.promoList[index].promo_name.toString(),
              price: productsController.promoList[index].buy_quantity.toString(),
              onTapCallback: () async{
                await cartController.setPromoData(promo:productsController.promoList[index],context:context,appDataController:appDataController).then((value) => addPromo(context));
              },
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