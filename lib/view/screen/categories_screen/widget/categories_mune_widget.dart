
import 'package:go_router/go_router.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_widgetz/flutter_widgetz.dart';
import 'package:provider/provider.dart';

import '../../../../model/database/database_model/categories.dart';


class CategoriesMenuWidget extends StatelessWidget {
  const CategoriesMenuWidget({ Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    AppDataController appDataController=Provider.of(context);
    ProductsController productsController=Provider.of(context);
    CartController cartController=Provider.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.purpleColor1,
      ),
      height: size.height,
      child: Column(
        children: [
          SizedBox(
            height: isOrientation?size.height*0.74:size.height*0.8,
            child: SingleChildScrollView(
              controller: ScrollController(),
              child: Column(
                children: [
                  Padding(padding: EdgeInsets.symmetric(vertical: 5,horizontal: 2),
                  child: InkWell(
                    onTap: (){
                      appDataController.setMenuOpen(false);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ARText(title: "MENU",fontColor: AppColors.white,size: PSize.veryLarge,),
                        SizedBox(width: 5,),
                        Icon(Icons.close,
                          color: AppColors.white,
                          size: 25,
                        )
                      ],
                    ),
                  ),),
                  const SizedBox(height: 10 ),
                  CategoriesMenuItem(
                selectionType: 1,
                data: productsController.categoriesList,
                onSelected: (index, value) async{
                  if(index==0){
                    await productsController.setDataCategories(value);
                    await productsController.getBestSeller(cartController);
                  }else{
                    await productsController.setDataCategories(value);
                    productsController.fetchProductsData(appDataController,productsController.offsetP,productsController.categories.id);
                    await productsController.setSupCategoriesList(value);
                  }
                  final currentPath = GoRouter.of(context).routeInformationProvider.value.uri.path;
                  print("$currentPath currentPath");
                  if(currentPath=='/MenuScreen/CategoriesScreen/ProductDetailsScreen'){
                    context.go('/MenuScreen/CategoriesScreen');
                  }else if(currentPath=='/MenuScreen/CategoriesScreen/ProductsScreen/ProductDetailsScreen'&&productsController.supCategoriesList.isNotEmpty){
                    context.go('/MenuScreen/CategoriesScreen');
                  }else if(currentPath=='/MenuScreen/CategoriesScreen/ProductsScreen/ProductDetailsScreen'){
                    context.go('/MenuScreen/CategoriesScreen/ProductsScreen');
                  }else if(currentPath=='/MenuScreen/CategoriesScreen/ProductsScreen'&&productsController.supCategoriesList.isNotEmpty){
                    context.go('/MenuScreen/CategoriesScreen');
                  }

                },),
                  const SizedBox(height: 10 * 2),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
class CategoriesMenuItem extends StatefulWidget {
  const CategoriesMenuItem({
    this.initialSelected = 0,
    required this.selectionType,
    required this.data,
    required this.onSelected,
    Key? key,
  }) : super(key: key);

  final int initialSelected;
  final int selectionType;
  final List<Categories> data;
  final Function(int index, Categories value) onSelected;

  @override
  State<CategoriesMenuItem> createState() => categoriesMenuItem();
}

class categoriesMenuItem extends State<CategoriesMenuItem> {
  late int selected;

  @override
  void initState() {
    super.initState();
    selected = widget.initialSelected;
  }

  @override
  Widget build(BuildContext context) {
    ProductsController productsController=Provider.of(context);
    return Column(
      children: widget.data.asMap().entries.map((e) {
        final index = e.key;
        final data = e.value;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: _Button(
            selected: productsController.categories.id.toString() == data.id.toString(),
            selectionType: widget.selectionType,
            onPressed: () {
              widget.onSelected(index, data);
              setState(() {
                selected = index;
              });
            },
            data: data,
          ),
        );
      }).toList(),
    );
  }
}

class _Button extends StatelessWidget {
  const _Button({
    required this.selectionType,
    required this.selected,
    required this.data,
    required this.onPressed,
    Key? key,
  }) : super(key: key);

  final int selectionType;
  final bool selected;
  final Categories data;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    AppDataController appDataController = Provider.of(context);
    Size size=MediaQuery.of(context).size;
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;

    return InkWell(
      onTap: onPressed,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 1),
            height: selected?isOrientation?size.height*0.15:size.height*0.12:isOrientation?size.height*0.1:size.height*0.08,
            width: size.width,
            child: Row(
              children: [
                Expanded(flex:2,child: Padding(
                  padding: EdgeInsets.all(5),
                  child: customImageWidget(image: data.image.toString()!="null"? data.image.toString():'assets/image_use/cat.png',type: data.image.toString()!="null"?1:2,radius: 0,
                      width: double.infinity,height: size.height*0.1,colors: AppColors.white,),
                )),
                Expanded(flex:6,child:ARText(title: data.name.toString(),
                  size: PSize.medium,
                  maxLines:2,
                  fontColor: AppColors.white,
                )),
              ],
            ),
          ),
          Divider(color: AppColors.whiteApp,thickness: 0.2,height: 1,indent:1),
          Positioned(
              left: 0,
              child: selected? customDivider(height:isOrientation?size.height*0.15:size.height*0.12,):Container())
        ],
      )
    );
  }


}
customDivider({required double height}){
  return SizedBox(
    height: height,
    width: 20,
    child:Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(flex: 1,child:SizedBox(
            width: 3,
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.secondlyColor
              ),
            )
        )),
        customImageWidget(image: 'assets/app_icons/play.png',type: 2,radius: 0,
          width: 30,height: 30,colors: AppColors.secondlyColor,),
        Expanded(flex: 1,child:SizedBox(
          width: 3,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.secondlyColor
            ),
          )
        )),

      ],
    ),
  );
}
