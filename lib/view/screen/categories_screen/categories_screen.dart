import 'package:quroosh_menu/view/screen/categories_screen/widget/categories_mune_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../model/database/database_model/companies.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import '../../widget/shared_components/search_widget.dart';
import 'widget/categories_item.dart';
import '../products_screen/widget/products_widget.dart';




class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({Key? key,}) : super(key: key);
  @override
  categoriesScreen createState() => categoriesScreen();
}

class categoriesScreen extends State<CategoriesScreen> {
  late CustomerController customerController;
  late ProductsController productsController;
  late AppDataController appDataController;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      productsController=Provider.of(context,listen: false);
      customerController=Provider.of(context,listen: false);
      appDataController=Provider.of(context,listen: false);
      productsController.restListProducts();
      productsController.restListPromo();
      productsController.fetchCategories(appDataController);
      customerController.getAllCustomer();
      cartController.setCustomer(Companies(),customerController:customerController,appDataController: appDataController);
    });

  }

  late CartController cartController;
  late bool visible;
  late bool isOrientation;
  late Size size;

  @override
  Widget build(BuildContext context) {
    customerController=Provider.of(context);
    cartController=Provider.of(context);
    appDataController=Provider.of(context);
    productsController=Provider.of(context);
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    size = MediaQuery.of(context).size;
    return ResponsiveHelper(
      mobileScreen: mobileScreen(),
      tabletScreen: tabletScreen(),
    );
  }

  mobileScreen(){
    return Scaffold(
      appBar: customAooBare(context:context,title:LocaleKeys.categories.tr(),onTap:(){
        context.go("/MenuScreen");
      }),
      backgroundColor: AppColors.whiteApp,
      body: Column(
        children: [
          Expanded(flex:10,child:
          Padding(padding: EdgeInsets.symmetric(horizontal: 10),
            child: GridView.builder(
                itemCount: productsController.categoriesList.length,
                padding: EdgeInsets.zero,
                controller: productsController.categoriesScroll,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: size.height * 0.01,
                    childAspectRatio: size.width / (size.height / 1.7),
                    crossAxisSpacing: size.width * 0.03),
                itemBuilder: (context, index) {
                  if (index == productsController.categoriesList.length+1) {
                    return productsController.loadingP
                        ? const SizedBox(
                      height: 200,
                      child: Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 4,
                        ),
                      ),
                    ) : Container();
                  }
                  print("${productsController.categoriesList[index].name.toString()}-${productsController.categoriesList[index].id.toString()}");
                  return CategoriesItemWidget(
                    image: productsController.categoriesList[index].image.toString(),
                    name: productsController.categoriesList[index].name.toString(),
                    onTapCallback: () async{
                      if(index==0){
                        await productsController.setDataCategories(productsController.categoriesList[index]);
                        await productsController.getBestSeller(cartController);
                      }else{
                      productsController.setIndexColorsTab(1);
                      await productsController.setDataCategories(productsController.categoriesList[index]);
                      productsController.fetchProductsData(appDataController,productsController.offsetP,productsController.categories.id);
                      }
                      context.go('/MenuScreen/CategoriesScreen/ProductsScreen');
                    },
                  );
                }),
          )
          )
        ],
      ),
    );
  }
  tabletScreen(){
    return Scaffold(
              appBar: customAooBare(context:context,title:LocaleKeys.categories.tr(),
                  onTap:(){context.go("/MenuScreen");
                  },hideIcon: true),
              backgroundColor: AppColors.whiteApp,
              body: Stack(
                children: [
                  Row(
                    children: [
                      appDataController.menuOpen?Expanded(flex: 1,child: CategoriesMenuWidget()):Container(),
                      Expanded(flex: isOrientation?7:4,child: Column(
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
                            Expanded(flex:10,child: productsController.supCategoriesList.isEmpty?
                            ProductsWidget(allProducts: false,isTab:true):
                            Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                              child: GridView.builder(
                                  itemCount: productsController.supCategoriesList.length,
                                  padding: EdgeInsets.zero,
                                  controller: productsController.categoriesScroll,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: isOrientation?4:3,
                                      mainAxisSpacing: size.height * 0.01,
                                      childAspectRatio: isOrientation?size.width / (size.height / 0.8):size.width / (size.height / 1.15),
                                      crossAxisSpacing: size.width * 0.03),
                                  itemBuilder: (context, index) {
                                    if (index == productsController.supCategoriesList.length+1) {
                                      return productsController.loadingP
                                          ? const SizedBox(
                                        height: 200,
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            strokeWidth: 4,
                                          ),
                                        ),
                                      ) : Container();
                                    }

                                    return CategoriesItemWidget(
                                      image: productsController.supCategoriesList[index].image.toString(),
                                      name: productsController.supCategoriesList[index].name.toString(),
                                      onTapCallback: () async{
                                        productsController.setIndexColorsTab(1);
                                        await productsController.setSupCategories(productsController.supCategoriesList[index]);
                                        productsController.fetchProductsData(appDataController,productsController.offsetP,productsController.supCategories.id,isSub:true);
                                        context.go('/MenuScreen/CategoriesScreen/ProductsScreen');
                                      },
                                    );
                                  }),
                            ) )
                          ])),
                    ],
                  ),
                  Positioned(
                     top: 20,
                      child: SizedBox(
                        width: size.width,
                        child:TopMenuWidget(hideMENU: true,hideMenu: false,onTap:  (){
                          context.go("/MenuScreen");
                        },),
                      )),
                ],
              ),
            );
  }
}
