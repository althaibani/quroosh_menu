import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class PromoItemWidget extends StatelessWidget {
  final String name;
  final String image;
  final String price;
  final VoidCallback onTapCallback;

  const PromoItemWidget(
      {Key? key,
        required this.image,
        required this.name,
        required this.price,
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
        surfaceTintColor: isOrientation?Color(0xffF3F5F7):AppColors.white,
        color: isOrientation?Color(0xffF3F5F7):AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        elevation: 0,
        child:Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            productsController.hideImage?Container():Expanded(flex:7,child: productsImageWidget(width: size.width,height: size.height*0.15,radius: 0,image: image,)),
            Expanded(flex:5,child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(flex:1,child:Container(
                  width: size.height*0.08,
                  height: size.height*0.06,
                  decoration: BoxDecoration(
                      gradient: AppColors.appGradient(),
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(15),
                        topLeft: Radius.circular(15),
                      )
                  ),
                  child: Icon(Icons.add,color: AppColors.white,),
                )),
                Expanded(flex:4,child:Padding(
                  padding:EdgeInsets.symmetric(horizontal: isOrientation?size.width*0.005:size.width*0.03,vertical:size.height*0.005 ) ,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ARText(title: name,
                        size: PSize.small,
                        maxLines:2,
                        fontColor: AppColors.black,
                      ),
                      ARText(title: price,
                        size: PSize.medium,
                        fontColor: AppColors.red,
                      ),
                    ],
                  ),)),
              ],
            )
            )
          ],
        ),
      ),
    );
  }
}
