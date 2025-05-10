import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../model/database/database_model/products.dart';
import '../../../widget/shared_components/image_widget.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:provider/provider.dart';
import '../product_details_screen.dart';
import 'dialog_add_products.dart';




class ProductsItemWidgetAnim extends StatelessWidget {
  final Products product;
  final int index;
  ProductsItemWidgetAnim(
      {Key? key,
        required this.index,
        required this.product})
      : super(
    key: key,
  );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isOrientation= MediaQuery.of(context).orientation == Orientation.landscape;
    AppDataController appDataController=Provider.of(context);
    ProductsController productsController=Provider.of(context);
    CartController cartController=Provider.of(context);
    LabeledGlobalKey widgetKey = LabeledGlobalKey("cartAnm");
    Widget mandatoryContainer = Container(
      key: widgetKey,
      padding: EdgeInsets.zero,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
      ),
      child: productsImageWidget(width: size.width,height: size.height*0.15,radius: 15,image:product.image.toString(),type: 2,),
    );
    print("${appDataController.appData.symbolLogoUrl} appDataController.appData.symbolLogoUrl");
    return InkWell(

      onTap: () async{
        //widgetKey = GlobalKey();
        try {
          print("${product.code} product.code");
          cartController.setProducts(product);
                 cartController.setProductData(context: context,
                    appDataController: appDataController,
                    products: product,
                    addDirectly:false);
          final currentPath = GoRouter.of(context).routeInformationProvider.value.uri.path;
          if(currentPath=='/MenuScreen/CategoriesScreen'){
            context.go('/MenuScreen/CategoriesScreen/ProductDetailsScreen');
          }else{
            context.go('/MenuScreen/CategoriesScreen/ProductsScreen/ProductDetailsScreen');
          }
        }catch(e){
          print(e);
        }
      },
      onDoubleTap: () async{
        cartController.setProducts(product);
        cartController.setProductData(context: context,
            appDataController: appDataController,
            products: product,
            addDirectly:false);
        final currentPath = GoRouter.of(context).routeInformationProvider.value.uri.path;
        if(currentPath=='/MenuScreen/CategoriesScreen'){
          context.go('/MenuScreen/CategoriesScreen/ProductDetailsScreen');
        }else{
          context.go('/MenuScreen/CategoriesScreen/ProductsScreen/ProductDetailsScreen');
        }
      },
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
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(flex:8,child: mandatoryContainer),
            Expanded(flex:3,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.purpleColor3,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15)
                    ),
                  ),
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ARText(title: product.name,
                        size: isOrientation?PSize.medium:PSize.medium,
                        maxLines:1,
                        fontWeight: FontWeight.w500,
                        fontColor: AppColors.white,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ARText(title: "${appDataController.appData.symbolLogoUrl!=null&&appDataController.appData.symbolLogoUrl!=""?"":appDataController.appData.defaultCurrency+" "}${NumberConverter.convertPriceZero(product.price)}",
                            size: isOrientation?PSize.medium:PSize.medium,
                            fontWeight: FontWeight.w500,
                            fontColor: AppColors.white,
                          ),
                          SizedBox(width: 2,),
                          appDataController.appData.symbolLogoUrl!=null&&appDataController.appData.symbolLogoUrl!=""?
                          customImageWidget(width: 15,height: 15,radius: 0,
                            image:appDataController.appData.symbolLogoUrl.toString(),
                            type: 1,colors:AppColors.white,):Container(),
                        ],
                      )
                    ],
                  ),
                )
            )
          ],
        ),
      )),
    );
  }

}
class AddToCartAnimation extends StatefulWidget {
  final Size size;
  final Offset position;
  final String productImage;

  const AddToCartAnimation({
    Key? key,
    required this.size,
    required this.position,
    required this.productImage,
  }) : super(key: key);

  @override
  _AddToCartAnimationState createState() => _AddToCartAnimationState();
}

class _AddToCartAnimationState extends State<AddToCartAnimation>
    with SingleTickerProviderStateMixin {
  AnimationController? _animationController;
  Animation<Offset>? _positionAnimation;
  Animation<double>? _sizeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 600),
    );

    _positionAnimation = Tween<Offset>(
      begin: widget.position,
      end: Offset(0, 0),
    ).animate(
      CurvedAnimation(
        parent: _animationController!,
        curve: Curves.linear,
      ),
    );

    _sizeAnimation = Tween<double>(
      begin: 2.0,
      end: 0.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController!,
        curve: Curves.easeOut,
      ),
    );

    _animationController!.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.of(context).pop();
      }
    });

    _animationController!.forward(from: 0.0);
  }

  @override
  void dispose() {
    _animationController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AnimatedBuilder(
        animation: _animationController!,
        builder: (BuildContext context, Widget? child) {
          return Stack(
            children: [
              Positioned(
                bottom: _positionAnimation!.value.dy,
                left: _positionAnimation!.value.dx,
                child: Transform.scale(
                  scale: _sizeAnimation!.value,
                  child: productsImageWidget(
                    radius: 0,image: widget.productImage,
                    width: widget.size.width,
                    height: widget.size.height,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
class CartItem extends StatefulWidget {
  int index;
  Position position;
  bool animate;
  final String image;
  CartItem(this.image,this.index,this.position,this.animate,);

  @override
  _CartItemState createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> with TickerProviderStateMixin {
  AnimationController? moveController;
  Animation? moveAnimation;

  AnimationController? scaleController;
  Animation? scaleAnimation;

  AnimationController? secondMoveController;
  Animation? secondMoveAnimation;

  Position? fromPosition;
  GlobalKey currentKey = GlobalKey();

  @override
  void initState() {
    moveController =
        AnimationController(vsync: this, duration: Duration(milliseconds: 700));
    secondMoveController =
        AnimationController(vsync: this, duration: Duration(milliseconds: 700));
    scaleController =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300),upperBound: .3);

    moveAnimation =
        CurvedAnimation(parent: moveController!, curve: Curves.easeInOut);
    scaleAnimation =
        CurvedAnimation(parent: scaleController!, curve: Curves.easeInOut);
    secondMoveAnimation =
        CurvedAnimation(parent: secondMoveController!, curve: Curves.easeInOut);
    moveController!.forward();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    fromPosition = widget.position;
    return Container(
        key: currentKey,
        height: 120,
        width: 90,
        child: 1 == 1 ? buildMoving() : buildStackMoving());
  }

  Widget buildMoving() {
    return AnimatedBuilder(
        animation: moveAnimation!,
        builder: (context, snapshot) {
          Position currentPosition;
          double x = 0, y = 0;
          if (currentKey.currentContext!.findRenderObject() != null) {
            currentPosition = getPositionbyKey(currentKey);
            x = fromPosition!.x -
                currentPosition.x +
                fromPosition!.size.width -
                90;
            y = fromPosition!.y - currentPosition.y;
          }
          if (x == 0) return Container();
          return Transform.translate(
              offset: Offset(x * (1 - moveAnimation!.value),
                  y * (1 - moveController!.value)),
              child: buildCard());
        });
  }

  Widget buildCard({double opacity = 1}) {
    return Column(
      children: <Widget>[
        Opacity(opacity: opacity, child: buildContainerImage()),
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
              border: Border.all(width: 1, color: Colors.black),
              borderRadius: BorderRadius.circular(10)),
          child: Center(
            child: Text('0'),
          ),
        )
      ],
    );
  }

  Widget buildContainerImage() {
    Size size = MediaQuery.of(context).size;
    return productsImageWidget(width: size.width,height: size.height*0.15,radius: 0,image: widget.image,);
  }

  Widget buildStackMoving() {

    if(widget.animate!){
      widget.animate=false;
      scaleController!.reset();
      scaleController!.forward();
      secondMoveController!.reset();
      secondMoveController!.forward();
    }
    return Stack(
      children: <Widget>[
        AnimatedBuilder(
            animation: scaleController!,
            builder: (context, snapshot) {
              return Transform.scale(scale: 1-scaleController!.value, child: buildCard(opacity: .4));
            }),
        AnimatedBuilder(
            animation: secondMoveAnimation!,
            builder: (context, snapshot) {
              Position currentPosition;
              double x = 0, y = 0;
              if (currentKey.currentContext!.findRenderObject() != null) {
                currentPosition = getPositionbyKey(currentKey);
                x = fromPosition!.x -
                    currentPosition.x +
                    fromPosition!.size.width -
                    90;
                y = fromPosition!.y - currentPosition.y;
              }
              if (x == 0) return Container();
              return Transform.translate(
                offset: Offset(x * (1 - secondMoveAnimation!.value),
                    y * (1 - secondMoveController!.value)),
                child: Center(
                    heightFactor: .9, child: buildContainerImage()),
              );
            })
      ],
    );
  }
}
class Position {
  double x;

  double y;
  Size size;

  Position(this.x, this.y, this.size);
}
Position getPositionbyKey(GlobalKey key) {
  RenderBox? box = key.currentContext!.findRenderObject() as RenderBox?;
  Size size = box!.size;
  Offset position = box.localToGlobal(Offset.zero); //this is global position
  double x = position.dx;
  double y = position.dy;
  return Position(x, y, size);
}
