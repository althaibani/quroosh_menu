import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/products.dart';
import 'package:quroosh_menu/view/screen/products_screen/widget/custom_slider_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../widget/dialog/dialog_note.dart';
import '../categories_screen/widget/categories_mune_widget.dart';



class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({Key? key,}) : super(key: key);

  @override
  productDetailsScreen createState() => productDetailsScreen();
}

class productDetailsScreen extends State<ProductDetailsScreen> {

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
      appBar: customAooBare(context:context,title:LocaleKeys.Product_details.tr(),hideIcon: true,onTap:()async{
        if(Navigator.canPop(context)){
          Navigator.pop(context);
        }else{
          context.go("/MenuScreen");
        }
      }),
      backgroundColor: AppColors.whiteApp,
      body: Stack(
        children: [
          Row(
            children: [
              appDataController.menuOpen?Expanded(flex: 1,child: CategoriesMenuWidget()):Container(),
              Expanded(flex:isOrientation?7:4,child: Column(
                children: [
                  SizedBox(height: 10,),
                  Expanded(flex:10,child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10)
                    ,child:isOrientation? Row(
                    children: [
                      Expanded(flex:1,child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30)
                      ,child:customImage(width: size.width*0.4,height: size.height*0.6))),
                      Expanded(flex:1,child:SingleChildScrollView(
    child:Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SizedBox(height: 10,),
                          customTitle(hideName: true),
                          customRow(isColumn:true),
                          SizedBox(height: 10,),
                          customSlaider(),

                        ],))),
                    ],
                  ):
                  SingleChildScrollView(
                      child:Column(
                        children: [
                          customImage(),
                          customTitle(),
                          cartController.productVariantsList.isNotEmpty?customVariants():Container(),
                          if(cartController.modifierList.isNotEmpty)
                          modifierWidget(),
                          customRow(),
                          SizedBox(height: 10,),
                          customSlaider(),

                        ],
                      )),
                  ))
                ],
              ),),
            ],
          ),
          Positioned(
              top: size.height*0.02,
              child: SizedBox(
                width: size.width,
                child:TopMenuWidget(hideMENU: true,hideMenu:false,onTap:  (){
                  Navigator.pop(context);
                },),
              )),

        ],
      ),
    );
  }
  Widget mobileScreen() {
    return Scaffold(
      appBar: customAooBare(context:context,title:LocaleKeys.Product_details.tr(),onTap:()async{
        if(Navigator.canPop(context)){
          Navigator.pop(context);
        }else{
          context.go("/MenuScreen");
        }
      }),
      backgroundColor: AppColors.whiteApp,
      body: Column(
        children: [
          SizedBox(height: 10,),
          Expanded(flex:10,child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10)
            ,child:SingleChildScrollView(
              child:Column(
                children: [
                  customImage(),
                  customTitle(),
                  cartController.productVariantsList.isNotEmpty?customVariants():Container(),
                  if(cartController.modifierList.isNotEmpty)
                    modifierWidget(),
                  customRow(),
                  SizedBox(height: 10,),
                  customSlaider(),
                ],
              )),
          ))
        ],
      ),
    );
  }

  customImage({double? width,double? height}){
    return productsImageWidget(width: width??size.width,height: height??size.width*0.5,fit: BoxFit.contain,
      radius: 0,image:cartController.products.image.toString(),type: 2,);
  }

  customRow({bool isColumn=false}){
    return  isColumn?Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        Container(
          width: size.width/2.5,
          height: size.height*0.07,
          decoration: BoxDecoration(
            border:Border.all(color: AppColors.purpleColor3,width: 2 ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(onPressed: (){
                cartController.increaseItemQuantity();
              }, icon: Icon(
                Icons.add,
                color: AppColors.purpleColor1,
                size: 25,
              ),),
              Expanded(child: Container(
                width: size.height*0.07,
                height: size.height*0.07,
                alignment: Alignment.center,
                child: ARTextField(
                    controller: cartController.itemQuantityController,
                    onChanged: (value){
                      bool a=true;
                      try{
                        double.parse(value);
                      } on FormatException {
                        a=false;
                        ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                      } finally {
                        if(a){
                          cartController.setItemQuantity(double.parse(value));
                        }
                      }
                    },
                    textInputType: TextInputType.number,
                    textSize: PSize.large,
                    inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                    hintText: NumberConverter.convertPriceZero(cartController.saleItem.unit_quantity),
                    contentPadding: EdgeInsets.all(0),
                    textAlign: TextAlign.center,
                    enabledInputBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.white),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    focuseInputBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.grey),
                      borderRadius: BorderRadius.circular(20),
                    )                          ),)),
              IconButton(onPressed: (){
                cartController.decreaseItemQuantity();

              }, icon: Icon(
                Icons.remove_outlined,
                color: AppColors.purpleColor1,
                size: 25,
              ),),
            ],
          ),
        ),
        SizedBox(height: 15,),
        cartController.productVariantsList.isNotEmpty?customVariants():Container(),
        SizedBox(height: 15,),
        if(cartController.modifierList.isNotEmpty)
          modifierWidget(),
        InkWell(
          onTap: (){
            if(cartController.saleItem.subtotal!=null){
              cartController.addItemCart(appDataController);
              Navigator.pop(context);
              ToastWidget.getToastModel(LocaleKeys.added.tr(), context);
            }
          },
          child:Container(
            width: size.width/2.5,
            height: size.height*0.07,
            decoration: BoxDecoration(
              color:AppColors.purpleColor3 ,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_circle,
                  color: AppColors.white,
                  size: 25,
                ),
                SizedBox(width: 5,),
                ARText(title: LocaleKeys.add_to_cart.tr(),
                  fontColor: AppColors.white,size: PSize.large,),
              ],
            ),
          ),
        ),
      ],
    ):
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(flex: 5,child: InkWell(
          onTap: (){
            if(cartController.saleItem.subtotal!=null){
              cartController.addItemCart(appDataController);
              Navigator.pop(context);
              ToastWidget.getToastModel(LocaleKeys.added.tr(), context);
            }
          },
          child:Container(
            width: size.width*0.3,
            height: size.height*0.07,
            decoration: BoxDecoration(
              color:AppColors.purpleColor3 ,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_circle,
                  color: AppColors.white,
                  size: 25,
                ),
                SizedBox(width: 5,),
                ARText(title: LocaleKeys.add_to_cart.tr(),
                  fontColor: AppColors.white,size: PSize.large,),
              ],
            ),
          ),
        )),
        SizedBox(width: 5,),
        Expanded(flex: 4,child: Container(
          width: size.width*0.25,
          height: size.height*0.07,
          decoration: BoxDecoration(
            border:Border.all(color: AppColors.purpleColor3,width: 2 ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(onPressed: (){
                cartController.increaseItemQuantity();
              }, icon: Icon(
                Icons.add,
                color: AppColors.purpleColor1,
                size: 25,
              ),),
              Expanded(child: Container(
                width: size.height*0.07,
                height: size.height*0.07,
                alignment: Alignment.center,
                child: ARTextField(
                    controller: cartController.itemQuantityController,
                    onChanged: (value){
                      bool a=true;
                      try{
                        double.parse(value);
                      } on FormatException {
                        a=false;
                        ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                      } finally {
                        if(a){
                          cartController.setItemQuantity(double.parse(value));
                        }
                      }
                    },
                    textInputType: TextInputType.number,
                    inputFormatters:[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                    hintText: NumberConverter.convertPriceZero(cartController.saleItem.unit_quantity),
                    contentPadding: EdgeInsets.all(0),
                    textAlign: TextAlign.center,
                    enabledInputBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.white),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    focuseInputBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColors.grey),
                      borderRadius: BorderRadius.circular(20),
                    )                          ),)),
              IconButton(onPressed: (){
                cartController.decreaseItemQuantity();

              }, icon: Icon(
                Icons.remove_outlined,
                color: AppColors.purpleColor1,
                size: 25,
              ),),
            ],
          ),
        ))
      ],
    );
  }

  modifierWidget(){
    return Column(
      children: [
        const Text("اضافات المنتج",
            style:
            TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SizedBox(
          height: size.height*0.24,
          child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: size.height * 0.0),
              scrollDirection: Axis.horizontal,
              itemCount: cartController.modifierList.length,
              itemBuilder: (context, index) {
                return _addonCard(
                    cartController.modifierList[index].name,
                    cartController.modifierList[index].image,
                    selectable: !cartController.saleItem.modifiers!.contains(cartController.modifierList[index]),
                    counter: cartController.modifierList[index].qun,
                    onAdd: (){
                      cartController.increaseModifier(index);
                    },
                    onRemove: (){
                      if(cartController.modifierList[index].qun==1){
                        cartController.addModifier(index);
                      }else{
                        cartController.decreaseModifier(index);
                      }
                    },
                    selectTap: (){
                      cartController.addModifier(index);
                    }
                );

              }),
        ),
      ],
    );
  }

  Widget _addonCard(String title, String imageUrl,
      {bool selectable = false,
        var counter = 0,
        VoidCallback? onAdd,
        VoidCallback? selectTap,
        VoidCallback? onRemove}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            productsImageWidget(image:imageUrl, width: 60, height: 60, radius: 0,),
            const SizedBox(height: 8),
            Text(title,
                style:
                const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            if (selectable)
              OutlinedButton(
                onPressed: selectTap,
                child: const Text("Select"),
              )
            else
              _buildCounter(
                count: counter,
                onAdd: onAdd ?? () {},
                onRemove: onRemove ?? () {},
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCounter({
    required count,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.remove, color: Colors.grey),
          ),
          Text("$count",
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          IconButton(
            onPressed: onAdd,
            icon: const Icon(Icons.add, color: AppColors.purpleColor),
          ),
        ],
      ),
    );
  }
  customTitle({bool hideName=false}){
    return  Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        !hideName?Container():ARText(title: cartController.products.name.toString(),fontColor: AppColors.purpleColor1,size: PSize.veryVeryLarge,),
        !hideName?Container():SizedBox(height: 15,),
        !hideName?Container():ARText(title: cartController.products.product_details??"",maxLines: 2,mainAxisAlignment: MainAxisAlignment.start,fontColor: AppColors.purpleColor1,size: PSize.large,),
        customDivider(width: size.width*0.7),
        hideName?Container():ARText(title: cartController.products.name.toString(),fontColor: AppColors.purpleColor1,size: PSize.large,),
        hideName?Container():ARText(title: cartController.products.product_details??"",maxLines: 2,mainAxisAlignment: MainAxisAlignment.start,fontColor: AppColors.purpleColor1,size: PSize.large,),
        SizedBox(height: 5,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: (){
                dialogNote(context,product: true);
              },
              child:Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color:AppColors.purpleColor3 ,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(0),
                    topRight: Radius.circular(25),
                    bottomRight: Radius.circular(0),
                  ),
                ),
                child: Icon(
                  Icons.note_add_outlined,
                  size: 30,
                  color: AppColors.white,
                ),
              ),
            ),
            ARText(title: "${appDataController.appData.defaultCurrency} ${NumberConverter.convertPriceZero(cartController.saleItem.unit_price)}",fontColor: AppColors.purpleColor1,size: PSize.large,),
            SizedBox(),
          ],
        ),
        !hideName?Container():SizedBox(height: 5,),
        customDivider(width: size.width*0.7),
      ],
    );
  }
  customVariants(){
    return Container(
      height: size.height/11,
      width: size.width,
          margin:EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(flex: 1,
                  child:ARText(title: LocaleKeys.product_variants.tr(),
                    size: PSize.medium,
                    maxLines: 2,
                    fontColor: AppColors.black,
                  )),
              Expanded(flex:4,child: ListView.builder(
                  padding: EdgeInsets.symmetric(vertical: size.height * 0.0),
                  scrollDirection: Axis.horizontal,
                  itemCount: cartController.productVariantsList.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                        onTap: ()async{
                          await cartController.setProductVariants(cartController.productVariantsList[index]);
                          cartController.setProductVariantsPrice();
                        },
                        child:
                        Container(
                            width: isOrientation?size.width/(cartController.productVariantsList.length+5):size.width/(cartController.productVariantsList.length+2),
                            alignment: Alignment.center,
                            margin: EdgeInsets.symmetric(horizontal: size.width*0.005),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color:  cartController.productVariants.id==cartController.productVariantsList[index].id?AppColors.white:AppColors.purpleColor,
                                border: Border.all(
                                    color: AppColors.purpleColor
                                )
                            ),
                            child: ARText(title:
                            cartController.productVariantsList[index].name.toString(),
                              size: PSize.small,
                              fontColor: cartController.productVariants.id==cartController.productVariantsList[index].id?AppColors.purpleColor:AppColors.white,)
                        ));

                  })
              ),
            ],
          ),
        );

  }


  customSlaider(){
    return  SizedBox(
      height: size.height*0.3,
      width: size.width,
      child: ProductList(
        products: productsController.productsList,
      ),
    );
  }
  customDivider({required double width}){
    return SizedBox(
      width: width,
      child: Row(
        children: [
          Expanded(
            child:  SizedBox(
              height: 3,
              child: Container(
                decoration:  BoxDecoration(
                    gradient: LinearGradient(
                        colors: [AppColors.whiteApp, AppColors.blackPrint],
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft
                    )
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              children: [
                Icon(Icons.star, size: 15,),
                Icon(Icons.star, size: 25,),
                Icon(Icons.star, size: 15,),
              ],
            ),
          ),
          Expanded(
            child:  SizedBox(
              height: 3,
              child: Container(
                decoration:  BoxDecoration(
                    gradient: LinearGradient(
                        colors: [AppColors.whiteApp, AppColors.blackPrint],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight
                    )
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}