import 'package:add_to_cart_animation/add_to_cart_animation.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import '../../../../controller/invoice_print_controller/invoice_print_controller.dart';
import '../../../../model/database/database_model/companies.dart';
import '../../../../root/root_management.dart';
import '../../../widget/dialog/dailog_attention.dart';
import '../../../widget/dialog/dialog_discount.dart';
import '../../../widget/dialog/dialog_note.dart';
import '../../../widget/dialog/dialog_pin_code.dart';
import '../../../widget/dialog/dialog_shipping.dart';
import '../../../widget/shared_components/done_pay_pop.dart';
import '../../sync_screen/my_progress.dart';
import '../../table_screen/widget/table_card.dart';
import 'cart_items_widget.dart';


class TabletCartWidget extends StatefulWidget {
  final bool payment;
  GlobalKey<CartIconKey>? cartKey;
  TabletCartWidget({Key? key,this.payment=false,this.cartKey}) : super(key: key);
  @override
  tabletCartWidget createState() => tabletCartWidget();
}
class tabletCartWidget extends State<TabletCartWidget> {
  @override
  void initState() {
    super.initState();

  }

  late AppDataController appDataController;
  late OrderController orderController;
  late SqlServerController sqlServerController;
  late InvoicePrintController invoicePrintController;
  late ProductsController productsController;
  late CustomerController customerController;
  late CartController cartController;
  late ServerSocket serverSocket;
  late Size size;
  late bool isOrientation;
  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    cartController=Provider.of(context);
    productsController=Provider.of(context);
    customerController=Provider.of(context);
    sqlServerController=Provider.of(context);
    orderController=Provider.of(context);
    appDataController=Provider.of(context);
    serverSocket=Provider.of(context);
    isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    invoicePrintController=Provider.of(context);
    return isOrientation?orientationBody():landscapeBody();
  }
  landscapeBody(){
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: customAooBare(context:context,title:LocaleKeys.cart.tr(),hideIcon: true,onTap:()
      async{context.go("/MenuScreen/CategoriesScreen");
      }),
      body:Stack(
        children: [
          Column(
            children: [
              Expanded(flex:2,child:Container()),
              Expanded(flex:2,child: Row(
                children: [
                  Expanded(flex: 3,child: ARTitleWithList<Companies>(
                    title: LocaleKeys.customers.tr(),
                    items: customerController.customerList,
                    color: AppColors.white,
                    selectedItem: cartController.customerValue,
                    width: size.width/1.8,
                    marginVertical:0,
                    height: size.height,
                    compareFn: (item, sItem) => item.company == sItem.company,
                    itemAsString:(u) => "${u.company}",
                    onChanged:(value){
                      cartController.setCustomer(value!);
                    },
                    maxHeight:  size.height*0.3,
                    dropdownValue:(context, unitsSelection){
                      return dropdownBuilder(context,unitsSelection!.company??"اختر عميل");
                    },
                    itemBuilder: (BuildContext context, ca,bool isSelected){
                      return itemBuilderWidget(context, null,ca.company,null,isSelected);
                    },
                    horizontal: true,
                  ),),
                  Expanded(flex: 1,child: InkWell(
                    onTap: () async {
                      dialogNote(context);
                    },
                    child: Container(
                      width:size.width,
                      margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: AppColors.purpleColor1,
                          borderRadius: BorderRadius.circular(25)
                      ),
                      child: ARText(title:LocaleKeys.note.tr(), size: PSize.medium,fontColor: AppColors.white,),
                    ),
                  )),
                ],
              )),
              Expanded(flex: 9,child: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                child: cartController.saleItemsList.isNotEmpty?ListView.builder(
                    itemCount: cartController.saleItemsList.length,
                    padding: EdgeInsets.symmetric(vertical: size.height * 0.01, horizontal: size.width * 0.00),
                    itemBuilder: (context, index) {
                      return CartItemWidget(
                        saleItems: cartController.saleItemsList[index],
                        priceController: cartController.priceController[index],
                        quantityController: cartController.quantityController[index],
                        onChangedPrice: (value){
                          bool a=true;
                          try{
                            double.parse(value);
                          } on FormatException {
                            a=false;
                            ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                          } finally {
                            if(a){
                              cartController.setItemCartPrice(index, double.parse(value));
                              if(cartController.checkHighestPriceItem(index,appDataController)){
                                dialogHighestPriceItem(context,cartController.saleItemsList[index].subtotal,appDataController);
                              }
                            }
                          }
                        },
                        onChangedQuantity: (value){
                          bool a=true;
                          try{
                            double.parse(value);
                          } on FormatException {
                            a=false;
                            ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                          } finally {
                            if(a){
                              if(appDataController.appData.plusMinusFromCart){
                                cartController.setItemCartQuantity(index, double.parse(value));
                                if(cartController.checkHighestPriceItem(index,appDataController)){
                                  dialogHighestPriceItem(context,cartController.saleItemsList[index].subtotal,appDataController);
                                }
                              }
                            }
                          }
                        },
                        increaseTap: () {
                          if (!cartController.sales.isCredit && !cartController.sales.isReturned) {
                            if(appDataController.appData.plusMinusFromCart){
                              cartController.increaseItemCartQuantity(index);
                            }else{
                              dialogPinCode(context, false,cart: true,onTap: (){
                                cartController.increaseItemCartQuantity(index);
                              });
                            }
                          }
                        },
                        decreaseTap: () {
                          if (!cartController.sales.isCredit) {
                            if(appDataController.appData.plusMinusFromCart){
                              cartController.decreaseItemCartQuantity(index);
                            }else{
                              dialogPinCode(context, false,cart: true,onTap: (){
                                cartController.decreaseItemCartQuantity(index);
                              });
                            }
                          }
                        },
                        deleteTap: () {
                          if (!cartController.sales.isCredit) {
                            if(appDataController.appData.deleteFromCart){
                              cartController.deleteFromCart(index);
                            }else{
                              dialogPinCode(context, false,cart: true,onTap: (){
                                cartController.deleteFromCart(index);
                              });
                            }
                          }
                        },
                      );
                    }):SizedBox(
                  height: double.infinity,
                  width: double.infinity,
                  child: ARText(title:LocaleKeys.cart_is_empty.tr(), size: PSize.veryVeryLarge,fontColor: AppColors.red,),
                ),)),
              SizedBox(height: 5,),
              appDataController.hideTable?Container():
              Expanded(flex: 1,child:Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(15)
                ),
                margin: EdgeInsets.symmetric(horizontal: 10),
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(flex: 5,child: ARText(title: 'رقم الطاولة :',
                      fontColor: AppColors.grey1,size: PSize.large,
                      mainAxisAlignment: MainAxisAlignment.start,
                    )),
                    Expanded(flex: 2,child: cartController.sales.table_id!=null?
                    ARText(title: cartController.sales.table_no.toString(),
                      fontColor: AppColors.grey1,size: PSize.large,
                      mainAxisAlignment: MainAxisAlignment.end,
                    ):InkWell(
                      onTap: (){
                        context.go("/MenuScreen/TableScreen",extra:Sample(fromCart:true));
                      },
                      child:Container(
                        decoration: BoxDecoration(
                          color:AppColors.purpleColor3 ,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        height: size.height,
                        child: ARText(title: 'اختيار طاولة',
                          fontColor: AppColors.white,size: PSize.large,),
                      ),
                    )),
                  ],
                ),
              ),),
              Expanded(flex: 7,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: (){
                            cartController.restData();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                color: AppColors.red1,
                                borderRadius: BorderRadius.circular(15)
                            ),
                            padding: EdgeInsets.symmetric(horizontal:10,vertical:3),
                            margin: EdgeInsets.symmetric(vertical:2),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ARText(title: "الحذف من السلة",
                                  size: PSize.large,
                                  maxLines: 2,
                                  fontColor: AppColors.white,
                                ),
                                Icon(Icons.delete_forever_outlined,
                                  color: AppColors.white,
                                  size: 35,),
                              ],
                            ),
                          ),
                        ),
                        rowCartItem(LocaleKeys.total_before_tax.tr(),NumberConverter.convertPriceZero(cartController.sales.total),borderType: 1),
                        rowCartItem(LocaleKeys.tax.tr(),NumberConverter.convertPriceZero(cartController.sales.total_tax)),
                        rowCartItem(LocaleKeys.total.tr(),NumberConverter.convertPriceZero(cartController.sales.grand_total),total: true,borderType: 2),

                      ],
                    ),
                  )),
              Expanded(flex: 2,child:  Row(
                children: [
                  Expanded(flex: 1,child:  InkWell(
                    onTap: () async {
                      if(cartController.saleItemsList.isNotEmpty){
                        loadingDialog();
                        if(appDataController.connectCashier.type==2&&await sqlServerController.getConnect(appDataController)){
                          await addNewOrder(context);
                        }else if(appDataController.connectCashier.type==1){
                          await addNewOrder(context);
                        }else{
                          closeLoadingDialog();
                          ToastWidget.getToastModel('الرجاء الارتباط بالسرفر', context);
                        }
                      }else{
                        ToastWidget.getToastModel(LocaleKeys.cart_is_empty.tr(), context);
                      }
                    },
                    child: Container(
                      width:size.width,
                      margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: AppColors.purpleColor1,
                          borderRadius: BorderRadius.circular(25)
                      ),
                      child: ARText(title:"اضافة الطلب", size: PSize.medium,fontColor: AppColors.white,),
                    ),
                  ),),
                  invoicePrintController.secondPrintersList.isEmpty&&invoicePrintController.allSecondPrintersList.isEmpty?
                  Container():Expanded(flex: 1,child:  InkWell(
                    onTap: () async {
                      if(cartController.saleItemsList.isNotEmpty){
                        loadingDialog();
                        if(appDataController.connectCashier.type==2&&await sqlServerController.getConnect(appDataController)){
                          await addNewOrder(context,printInvoice: true);
                        }else if(appDataController.connectCashier.type==1){
                          await addNewOrder(context,printInvoice: true);
                        }else{
                          closeLoadingDialog();
                          ToastWidget.getToastModel('الرجاء الارتباط بالسرفر', context);
                        }
                      }else{
                        ToastWidget.getToastModel(LocaleKeys.cart_is_empty.tr(), context);
                      }
                    },
                    child: Container(
                      width:size.width,
                      margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: AppColors.purpleColor1,
                          borderRadius: BorderRadius.circular(25)
                      ),
                      child: ARText(title:"اضافة الطلب وارسال للمطبخ", maxLines: 2,
                        size: PSize.medium,fontColor: AppColors.white,),
                    ),
                  ),),
                  cartController.sales.orderEdit?Expanded(flex: 1,child: InkWell(
                    onTap: () async {
                      context.go("/MenuScreen/CategoriesScreen");
                    },
                    child: Container(
                      width:size.width,
                      margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: AppColors.purpleColor1,
                          borderRadius: BorderRadius.circular(25)
                      ),
                      child: ARText(title:LocaleKeys.add_product.tr(), size: PSize.medium,fontColor: AppColors.white,),
                    ),
                  )):Container(),
                ],
              ),),
            ],
          ),
          Positioned(
              top: 0,
              child: SizedBox(
                width: size.width,
                child: TopMenuWidget(title: LocaleKeys.cart.tr(),
                  hideMENU: true,isCart: true,onTap:  (){
                    context.go("/MenuScreen/CategoriesScreen");
                  },),
              )),
        ],
      )
    );
  }
  orientationBody(){
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: customAooBare(context:context,title:LocaleKeys.cart.tr(),hideIcon: true,onTap:()async{
        context.go("/MenuScreen/CategoriesScreen");
      }),
      body:Stack(
        children: [
          Row(
            children: [
              Expanded(flex: 3,child: Column(
                children: [

                  Expanded(child: Row(
                    children: [
                      Expanded(flex:3,child: ARTitleWithList<Companies>(
                        title: LocaleKeys.customers.tr(),
                        items: customerController.customerList,
                        color: AppColors.white,
                        selectedItem: cartController.customerValue,
                        width: size.width/4,
                        compareFn: (item, sItem) => item.company == sItem.company,
                        itemAsString:(u) => "${u.company}",
                        onChanged:(value){
                          cartController.setCustomer(value!);
                        },
                        maxHeight:  size.height*0.3,
                        dropdownValue:(context, unitsSelection){
                          return dropdownBuilder(context,unitsSelection!.company??"اختر عميل");
                        },
                        itemBuilder: (BuildContext context, ca,bool isSelected){
                          return itemBuilderWidget(context, null,ca.company,null,isSelected);
                        },
                        horizontal: true,
                      ),),
                      Expanded(flex:1,child: InkWell(
                        onTap: () async {
                          dialogNote(context);
                        },
                        child: Container(
                          width:size.width,
                          margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: AppColors.purpleColor1,
                              borderRadius: BorderRadius.circular(25)
                          ),
                          child: ARText(title:LocaleKeys.note.tr(), size: PSize.medium,fontColor: AppColors.white,),
                        ),
                      )),

                    ],
                  )),
                  Expanded(flex:10,child: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                    child: cartController.saleItemsList.isNotEmpty?ListView.builder(
                        itemCount: cartController.saleItemsList.length,
                        padding: EdgeInsets.symmetric(vertical: size.height * 0.01, horizontal: size.width * 0.00),
                        itemBuilder: (context, index) {
                          return CartItemWidget(
                            saleItems: cartController.saleItemsList[index],
                            priceController: cartController.priceController[index],
                            quantityController: cartController.quantityController[index],
                            onChangedPrice: (value){
                              bool a=true;
                              try{
                                double.parse(value);
                              } on FormatException {
                                a=false;
                                ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                              } finally {
                                if(a){
                                  cartController.setItemCartPrice(index, double.parse(value));
                                  if(cartController.checkHighestPriceItem(index,appDataController)){
                                    dialogHighestPriceItem(context,cartController.saleItemsList[index].subtotal,appDataController);
                                  }
                                }
                              }
                            },
                            onChangedQuantity: (value){
                              bool a=true;
                              try{
                                double.parse(value);
                              } on FormatException {
                                a=false;
                                ToastWidget.getToastModel(LocaleKeys.Negative_characters_not_allowed.tr(), context);
                              } finally {
                                if(a){
                                  if(appDataController.appData.plusMinusFromCart){
                                    cartController.setItemCartQuantity(index, double.parse(value));
                                    if(cartController.checkHighestPriceItem(index,appDataController)){
                                      dialogHighestPriceItem(context,cartController.saleItemsList[index].subtotal,appDataController);
                                    }
                                  }
                                }
                              }
                            },
                            increaseTap: () {
                              if (!cartController.sales.isCredit && !cartController.sales.isReturned) {
                                if(appDataController.appData.plusMinusFromCart){
                                  cartController.increaseItemCartQuantity(index);

                                }else{
                                  dialogPinCode(context, false,cart: true,onTap: (){
                                    cartController.increaseItemCartQuantity(index);

                                  });
                                }
                              }
                            },
                            decreaseTap: () {
                              if (!cartController.sales.isCredit) {
                                if(appDataController.appData.plusMinusFromCart){
                                  cartController.decreaseItemCartQuantity(index);
                                }else{
                                  dialogPinCode(context, false,cart: true,onTap: (){
                                    cartController.decreaseItemCartQuantity(index);
                                  });
                                }
                              }
                            },
                            deleteTap: () {
                              if (!cartController.sales.isCredit) {
                                if(appDataController.appData.deleteFromCart){
                                  cartController.deleteFromCart(index);
                                }else{
                                  dialogPinCode(context, false,cart: true,onTap: (){
                                    cartController.deleteFromCart(index);
                                  });
                                }
                              }
                            },
                          );
                        }):SizedBox(
                      height: double.infinity,
                      width: double.infinity,
                      child: ARText(title:LocaleKeys.cart_is_empty.tr(), size: PSize.veryVeryLarge,fontColor: AppColors.red,),
                    ),))
                ],
              )),
              Expanded(flex: 4,child: Column(
                children: [
                  appDataController.hideTable?Container():Expanded(flex:1,child: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                      child:Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                                border: Border(
                                    left: BorderSide(color: AppColors.blackPrint,width: 2)
                                )
                            ),
                            child: ARText(title:LocaleKeys.Tables.tr(), size: PSize.large,fontColor: AppColors.blackPrint,),
                          ),
                          Expanded(
                              child: ListView.builder(
                                  itemCount: cartController.deptList.length,
                                  scrollDirection: Axis.horizontal,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 5,
                                      vertical:5),
                                  itemBuilder: (context, index) {
                                    return
                                      InkWell(
                                          onTap: () async {
                                            await cartController.setDept(cartController.deptList[index]);
                                            await cartController.getTables(appDataController,serverSocket);
                                          },
                                          child: Container(
                                              margin: EdgeInsets.symmetric(horizontal: 2),
                                              padding: EdgeInsets.symmetric(horizontal: 12),
                                              height: size.height * 0.08,
                                              alignment: Alignment.center,
                                              child: ARText(title: cartController.deptList[index].name.toString()
                                                  .toString(), size: PSize.medium,
                                                fontColor:  cartController.deptList[index].id != cartController.dept.id
                                                    ? AppColors.greyN2
                                                    : AppColors.blackPrint,)

                                          ));
                                  })
                          ),
                        ],
                      )
                  )),
                  appDataController.hideTable?Container():Expanded(flex:3,child: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                    child: cartController.restTable.id!=null?Stack(
                      children: [
                        Row(
                          children: [
                            TableCardWidget(
                              resturantTables: cartController.restTable,
                              isCart: true,
                              onTap: () async{

                              },
                            )

                          ],
                        ),
                        Positioned(
                            top: 5,
                            right: 8,
                            child: InkWell(
                              onTap: (){
                                cartController.restRestTable();
                              },
                              child: Icon(
                                Icons.change_circle_outlined,
                                color: AppColors.redN3,
                                size:  30 ,
                              ),
                            ))
                      ],
                    ):cartController.loading?SizedBox(
                      height: size.height,
                      child: Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 5,
                          valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
                        ),
                      ),
                    ):ListView.builder(
                        itemCount: cartController.rRestTableList.length,
                        padding: EdgeInsets.zero,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {

                          return TableCardWidget(
                            resturantTables: cartController.rRestTableList[index],
                            isCart: true,
                            onTap: () async{
                              if(appDataController.connectCashier.type==1){
                              if(cartController.rRestTableList[index].isActive.toString()=='1'){
                              cartController.setRestTable(cartController.rRestTableList[index]);
                              cartController.setInvoiceOrderData();
                              }else{
                                ToastWidget.getToast("الطاولة محجوزة");
                               }
                              }else{
                                if(cartController.rRestTableList[index].StatusId.toString()!='2'){
                                  cartController.setRestTable(cartController.rRestTableList[index]);
                                  cartController.setInvoiceOrderData();
                                }else{
                                  ToastWidget.getToast("الطاولة محجوزة");
                                }
                              }
                              },
                          );
                        }),
                  )),
                  Expanded(flex: 4,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              onTap: (){
                                cartController.restData();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: AppColors.red1,
                                    borderRadius: BorderRadius.circular(15)
                                ),
                                padding: EdgeInsets.symmetric(horizontal:10,vertical:3),
                                margin: EdgeInsets.symmetric(vertical:2),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    ARText(title: "الحذف من السلة",
                                      size: PSize.large,
                                      maxLines: 2,
                                      fontColor: AppColors.white,
                                    ),
                                    Icon(Icons.delete_forever_outlined,
                                      color: AppColors.white,
                                      size: 35,),
                                  ],
                                ),
                              ),
                            ),
                            rowCartItem(LocaleKeys.total_before_tax.tr(),NumberConverter.convertPriceZero(cartController.sales.total),borderType: 1),
                            rowCartItem(LocaleKeys.tax.tr(),NumberConverter.convertPriceZero(cartController.sales.total_tax)),
                            rowCartItem(LocaleKeys.total.tr(),NumberConverter.convertPriceZero(cartController.sales.grand_total),total: false,borderType: 2),
                          ],
                        ),
                      )),
                  Expanded(flex: 1,child:  Row(
                    children: [
                      Expanded(flex: 1,child:  InkWell(
                        onTap: () async {
                          if(cartController.saleItemsList.isNotEmpty){
                            loadingDialog();
                            if(appDataController.connectCashier.type==2&& await sqlServerController.getConnect(appDataController)){
                              await addNewOrder(context);
                            }else if(appDataController.connectCashier.type==1){
                              await addNewOrder(context);
                            }else{
                              closeLoadingDialog();
                              ToastWidget.getToastModel('الرجاء الارتباط بالسرفر', context);
                            }
                          }else{
                            ToastWidget.getToastModel(LocaleKeys.cart_is_empty.tr(), context);
                          }
                        },
                        child: Container(
                          width:size.width,
                          margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: AppColors.purpleColor1,
                              borderRadius: BorderRadius.circular(25)
                          ),
                          child: ARText(title:"اضافة الطلب", size: PSize.large,fontColor: AppColors.white,),
                        ),
                      ),),
                      invoicePrintController.secondPrintersList.isEmpty&&invoicePrintController.allSecondPrintersList.isEmpty?
                      Container():Expanded(flex: 1,child:  InkWell(
                        onTap: () async {
                          if(cartController.saleItemsList.isNotEmpty){
                            loadingDialog();
                            if(appDataController.connectCashier.type==2&&await sqlServerController.getConnect(appDataController)){
                              await addNewOrder(context,printInvoice: true);
                            }else if(appDataController.connectCashier.type==1){
                              await addNewOrder(context,printInvoice: true);
                            }else{
                              closeLoadingDialog();
                              ToastWidget.getToastModel('الرجاء الارتباط بالسرفر', context);
                            }
                          }else{
                            ToastWidget.getToastModel(LocaleKeys.cart_is_empty.tr(), context);
                          }
                        },
                        child: Container(
                          width:size.width,
                          margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: AppColors.purpleColor1,
                              borderRadius: BorderRadius.circular(25)
                          ),
                          child: ARText(title:"اضافة الطلب وارسال للمطبخ", maxLines: 2,
                            size: PSize.medium,fontColor: AppColors.white,),
                        ),
                      ),),
                      cartController.sales.orderEdit?Expanded(flex: 1,child: InkWell(
                        onTap: () async {
                          context.go("/MenuScreen/CategoriesScreen");
                        },
                        child: Container(
                          width:size.width,
                          margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: AppColors.purpleColor1,
                              borderRadius: BorderRadius.circular(25)
                          ),
                          child: ARText(title:LocaleKeys.add_product.tr(), size: PSize.medium,fontColor: AppColors.white,),
                        ),
                      )):Container(),

                    ],
                  )),

                ],
              )),

            ],
          ),
          Positioned(
            top: 10,
            child: SizedBox(
              width: size.width,
              child:TopMenuWidget(hideMENU: true,onTap:  (){
                context.go("/MenuScreen/CategoriesScreen");
                },),
            )
          )
        ],
      ),
    );
  }
  rowCartItem(title,title2,{GestureTapCallback? onTap,IconData? icons,bool
  total=false,Widget? child,int borderType=0}){
    return Container(
      decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: borderType==1?BorderRadius.only(
            topRight: Radius.circular(15),
            topLeft: Radius.circular(15),
          ):borderType==2?BorderRadius.only(
            bottomRight: Radius.circular(15),
            bottomLeft: Radius.circular(15),
          ):BorderRadius.zero
      ),
      padding: EdgeInsets.symmetric(horizontal:10,vertical:!total&&icons!=null?2:3),
      margin: EdgeInsets.symmetric(vertical:2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          icons!=null?Row(children: [
            Icon(icons,
              color: AppColors.grey1,
              size: 25,),
            Padding(padding: EdgeInsets.symmetric(horizontal: 5),
              child: ARText(title: title,
                size: PSize.medium,
                maxLines: 2,
                fontColor: AppColors.grey1,
              ),)

          ],):ARText(title: title,
            size: !total?PSize.medium:PSize.veryLarge,
            maxLines: 2,
            fontColor: !total?AppColors.grey1:AppColors.black,
          ),
          onTap!=null?Row(
            children: [
              InkWell(
                onTap:onTap,
                child: Icon(Icons.edit,
                  color: AppColors.grey1,
                  size: 25,),
              ),
              SizedBox(width: 4,),
              ARText(title: "${title2}",
                size: PSize.medium,
                maxLines: 2,
                fontColor: AppColors.grey1,
              ),
            ],
          ):child??ARText(title: "${title2}",
            size: !total?PSize.large:PSize.veryLarge,
            maxLines: 2,
            fontColor: !total?AppColors.grey1:AppColors.black,
          ),
        ],
      ),);
  }
  Future<void> addNewOrder(BuildContext context,{bool printInvoice=false})async {
    if (await NetworkCheckerImplement().getLocalIPAddress()!='') {
      if (cartController.sales.reference_no != 0 && cartController.sales.reference_no != null) {
        closeLoadingDialog();
        dialogUpdateOrder(context, orderController, cartController, appDataController, serverSocket,invoicePrintController,printInvoice:printInvoice);
      } else {
//        loadingDialog();
        //orderController.setOrderStatus(cartController,printInvoice?2:1);
        bool addNewOrder=await orderController.addOrder(appDataController, cartController,context, order: true);
        if(addNewOrder){
          if (appDataController.connectCashier.type == 1) {
            await serverSocket.sendOrderToServer(appDataController,
                orderController.orderData.orders!).then((onValue) {
              print("${onValue} onValue");
              closeLoadingDialog();
              if(onValue==1){
                doneDialogPop();
              }else if(onValue==3){
                ToastWidget.getToastModel("يرجئ اضافة اعدادات الكاشير", context);
              }else{
                doneDialogPop(type: 2);
              }
            });
          }
          else {
            closeLoadingDialog();
            doneDialogPop();
          }
          if(printInvoice){
            await invoicePrintController.setInvoiceDataForPrint(
              sales: cartController.sales,
              invoiceItems: cartController.saleItemsList,
            );
            cartController.restData();
            context.go('/PrintScreen');
          }else{
            cartController.restData();
            context.go("/MenuScreen");
          }
        }else{
          closeLoadingDialog();
          ToastWidget.getToastModel("هناك مشكلة في ارسال البيانات للسرفر", context);
        }
      }
    } else {
      ToastWidget.getToastModel(LocaleKeys.wifi_wrong.tr(), context);
    }
  }

}
