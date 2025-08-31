import 'package:quroosh_menu/view/screen/products_screen/widget/producta_item_animation.dart';
import 'package:flutter/material.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:provider/provider.dart';
import '../../../../model/database/database_model/products.dart';
import '../../../widget/shared_components/gradient_icon.dart';
import '../../products_screen/widget/dialog_add_products.dart';
import '../../products_screen/widget/dialog_add_products_variants.dart';

class CategoriesItemWidget extends StatelessWidget {
  final String name;
  final String image;
  final VoidCallback onTapCallback;
  const CategoriesItemWidget(
      {Key? key,
        required this.image,
        required this.name,
        required this.onTapCallback})
      : super(
    key: key,
  );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation= MediaQuery.of(context).orientation == Orientation.landscape;
    AppDataController appDataController=Provider.of(context);
    ProductsController productsController=Provider.of(context);
    return InkWell(
      onTap: () => onTapCallback(),
      child: Card(
          color: Colors.white,
         surfaceTintColor: Colors.white,
          shadowColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 10,
          child:Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 15,
                  spreadRadius: 3,
                  offset: const Offset(2, -4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex:8,child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.purpleColor3,
                    borderRadius: BorderRadius.circular(0),
                  ),
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(15),
                  child: customImageWidget(image: image!="null"? image:'assets/image_use/cat.png',type: image!="null"?1:2,radius: 0,
                      width: double.infinity,height: size.height*0.1,colors: image!="null"?null:AppColors.white,),
                )),
                Expanded(flex:3,child:Container(
                  decoration: BoxDecoration(
                    color: AppColors.purpleColor3,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15)
                    ),
                  ),
                  width: double.infinity,
                  padding:EdgeInsets.symmetric(horizontal: isOrientation?size.width*0.005:size.width*0.03,vertical:size.height*0.005 ) ,
                  child: ARText(title: name,
                    size: isOrientation?PSize.large:PSize.medium,
                    fontWeight: FontWeight.w500,
                    maxLines:2,
                    fontColor: AppColors.white,
                  ),)),
              ],
            ),
          ),
      ),
    );
  }
}
