import 'package:quroosh_menu/model/database/database_model/coupons.dart';
import 'package:quroosh_menu/model/database/database_model/response_post_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../model/database/database_model/categories.dart';
import '../../model/database/database_model/combo_items.dart';
import '../../model/database/database_model/companies.dart';
import '../../model/database/database_model/dept.dart';
import '../../model/database/database_model/drop_down_model.dart';
import '../../model/database/database_model/modifiers.dart';
import '../../model/database/database_model/product_prices.dart';
import '../../model/database/database_model/product_variants.dart';
import '../../model/database/database_model/products.dart';
import '../../model/database/database_model/promo.dart';
import '../../model/database/database_model/promo_details.dart';
import '../../model/database/database_model/resturant_emp.dart';
import '../../model/database/database_model/resturant_emp_types.dart';
import '../../model/database/database_model/resturant_tables.dart';
import '../../model/database/database_model/sale_items.dart';
import '../../model/database/database_model/sales.dart';
import '../../model/database/database_model/tax_rates.dart';
import '../../model/database/database_model/units.dart';
import '../../model/database/database_model/warehouses_products.dart';
import '../../model/database/sql_server_database_helper.dart';
import '../helper/core_export.dart';

enum HomeState { normal, cart }

class CartController with ChangeNotifier {
//  LabeledGlobalKey<CartIconKey> cartKeyTablet= LabeledGlobalKey<CartIconKey>("cart");
//  LabeledGlobalKey<CartIconKey> cartKeyMobile= LabeledGlobalKey<CartIconKey>("cart");
  late Function(GlobalKey) runAddToCartAnimation;

  HomeState homeState = HomeState.normal;
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  final SqlServerDatabaseHelper sqlServerDatabaseHelper= SqlServerDatabaseHelper();
  double tax=0.0,subtotal=0.0;
  int categoryIndex = 0,productIndex = 0,indexTab = 1,indexItemBar = 1;
  bool favorite=false;
  bool couponStart=false;
  String? dateEnd = DateFormat('yyyy-MM-dd hh:mm', "en").format(DateTime.now().add(const Duration(minutes: 30))).toString();
  List<Dept> deptList =[];
  bool loading=false;
  List<ResturantTables> rRestTableList =[];
  List<ResturantEmpTypes> restEmpTypesList =[];
  List<ResturantEmp> restEmpList =[];
  List<DropDownModel2> invoiceStatueList = [
    DropDownModel2(id: 1, name: "مكتمل", Ename: "completed"),
    DropDownModel2(id: 2, name: "قيد الانتظار", Ename: "pending"),
    DropDownModel2(id: 3, name: "مرتجع", Ename: "returned"),
  ];
  ResturantTables restTable=ResturantTables();
  Dept dept=Dept();
  ResturantEmpTypes restEmpTypes=ResturantEmpTypes();
  ResturantEmp restEmp=ResturantEmp();
  List<Units> unitsList = [];
  List<ProductVariants> productVariantsList = [];
  ProductVariants productVariants=ProductVariants();
  Units unitsValue = Units();
  Companies customerValue = Companies();
  Sales sales = Sales(salesDiscount: true);
  SaleItems saleItem = SaleItems();
  SaleItems promoItem = SaleItems();
  TextEditingController itemPriceController = TextEditingController();
  TextEditingController itemEditPriceController = TextEditingController();
  TextEditingController itemQuantityController = TextEditingController();
  TextEditingController notController = TextEditingController();
  TextEditingController shippingController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController couponsController = TextEditingController();
  List<TextEditingController> priceController = [];
  List<TextEditingController> quantityController = [];
  List<SaleItems> orderItemsList = [];
  List<SaleItems> saleItemsList = [];
  List saleItemsDeletedList = [];
  List<Modifier> modifierList = [];
  List<DropDownModel2> orderTypeList = [
    DropDownModel2(id: 1, name: "محلي", Ename: "here"),
    DropDownModel2(id: 2, name: "سفري", Ename: "take out"),
    DropDownModel2(id: 3, name: "توصيل", Ename: "delivery"),
  ];
  List<String> errorCouponList=[
    'الرجاء الارتباط بالانترنت',
    'تم اضافة كوبون الخصم',
    'سعر الفاتورة اقل من السعر المحدد لخصم الكوبون',
    'سعر الفاتورة اكثر من السعر المحدد لخصم الكوبون',
    'الكوبون غير موجود',
  ];
  late DropDownModel2 orderTypeValue=orderTypeList.first;
  Products products=Products();
  Future<void> setProductData({Products? products,required BuildContext context,bool scanner = false,bool promo = false,bool addDirectly = false, String? barcodeScanner,
    required AppDataController appDataController}) async {
    await restDataItem();
    Products? item=products!=null?Products.fromMap(products.toMap()):Products();
    List<ProductPrices> productsPriceGroup = [];
    if (scanner) {
      if (appDataController.electronicScale!) {
        String codeScan = barcodeScanner!;
        codeScan = codeScan.substring(appDataController.correctNumberScaleCode, codeScan.length);
        barcodeScanner = codeScan.substring(0, appDataController.lengthProductBarcode);
        String codePrice = codeScan.substring(barcodeScanner.length ,barcodeScanner.length+appDataController.lengthWeightBars);
        String codePriceC = codePrice.substring(0, appDataController.correctNumberScale);
        String codePriceD = codePrice.substring(codePriceC.length,codePriceC.length+appDataController.decimalNumberScale);
        String codeScanPrice = "$codePriceC.$codePriceD";
        saleItem.quantity = appDataController.electronicScaleType! ? double.parse(codeScanPrice) : 1;
        saleItem.unit_quantity=saleItem.quantity;
        saleItem.unit_price = appDataController.electronicScaleType! ? 1 : double.parse(codeScanPrice);
      }
      productsPriceGroup = await _databaseHelper.retrieveAllProductPricesFromDb('SELECT * FROM sma_product_prices WHERE  product_code="$barcodeScanner" and price_group_id ="${customerValue.price_group_id??0}" ');
      List<Products> items = productsPriceGroup.isNotEmpty ? await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products WHERE code = "${productsPriceGroup.last.product_code}"')
          : await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products WHERE code = "$barcodeScanner"');
      item = items.isNotEmpty ? items.first : null;
      item!.price=productsPriceGroup.isNotEmpty?productsPriceGroup.first.price:item.price;
    }
    item.price = item.price.toString().replaceAll(',', '');
    if (item.id != null) {
      if (item.price != "" || item.price != " " || item.price != null || item.price != "null") {
        List<WarehousesProducts> warehousesProductsList = await _databaseHelper.retrieveWarehousesProductsFromDb('SELECT * FROM sma_warehouses_products WHERE  product_id = "${item.id}"');
        try{
          modifierList = await _databaseHelper.retrieveModifierFromDb('''
  SELECT m.*
  FROM sma_modifiers AS m
  INNER JOIN sma_category_modifiers AS cm
    ON m.id = cm.modifier_id
  WHERE cm.category_id = ${item.category_id}
  GROUP BY m.id;
''');
          print("${modifierList.length} modifierList.length");
        }catch(e){
          print("${modifierList.length} modifierList.length");
          modifierList=[];
        }
        saleItem.modifiers=[];saleItem.totalQuantityAll = warehousesProductsList.isNotEmpty ? warehousesProductsList.first.quantity??0 : 0;
        unitsList = await _databaseHelper.retrieveAllUnitsFromDb('SELECT * FROM sma_units WHERE  id = ${item.unit ?? 0}');
        productVariantsList = promo?[]:await _databaseHelper.retrieveProductVariantsFromDb('SELECT * FROM sma_product_variants where product_id="${item.id}"');
        productVariants=productVariantsList.isNotEmpty?productVariantsList.first:ProductVariants();
        saleItem.price=item.price;
        item.price=productVariants.price!=null?NumberConverter.convertPriceDoublePost3(productVariants.price)
            +NumberConverter.convertPriceDoublePost3(item.price):item.price;
        List<Units> saleUnitsList = item.sale_unit.toString()==item.sale_unit.toString()?[]:await _databaseHelper.retrieveAllUnitsFromDb('SELECT * FROM sma_units WHERE  id = ${item.sale_unit ?? 0}');
        saleUnitsList.isNotEmpty ? unitsList.add(saleUnitsList.first) : unitsList;
        productsPriceGroup = promo?[]:await _databaseHelper.retrieveAllProductPricesFromDb('SELECT * FROM sma_product_prices WHERE  product_id="${item.id}" and price_group_id ="${customerValue.price_group_id??0}" ');
        if (productsPriceGroup.isNotEmpty) {
          item.price=promo?item.price:productsPriceGroup.isNotEmpty?productsPriceGroup.first.price:item.price;
          if (productsPriceGroup.first.product_unit_id.toString() != item.unit.toString()) {
            List<Units> productsPriceUnit = await _databaseHelper.retrieveAllUnitsFromDb('SELECT * FROM sma_units WHERE  id = ${productsPriceGroup.first.product_unit_id ?? 0}');
            if(productsPriceUnit.isNotEmpty){
              productsPriceUnit.first.groupPrice = double.parse(productsPriceGroup.first.price.toString());
              unitsList.insert(0,productsPriceUnit.first);
            }
          }else{
            unitsList.first.groupPrice = double.parse(productsPriceGroup.first.price.toString());
          }
        }
        unitsValue=unitsList.isNotEmpty?unitsList.first:Units();
        bool checkQuantityBalance=await setComboItem(item,appDataController);
        saleItem.checkQuantityBalance=checkQuantityBalance;
        List<SaleItems> results = saleItemsList.where((user) => user.product_code.toString()==item!.code.toString()
            && user.option_id.toString()==productVariants.id.toString()).toList();
        if(results.isNotEmpty){
          saleItem=SaleItems.fromCartMap(results.first.toCartMap());
          saleItem.totalQuantity=saleItem.totalQuantityAll-saleItem.quantity;
          if(addDirectly&&productVariantsList.isEmpty){
            increaseQuantity();
          }
        }else{
          await setInvoiceItem(item,appDataController);
        }
        if(addDirectly){
          if(productVariantsList.isEmpty && !scanner && !promo){
            addItemCart(appDataController);
          }else{
            if(scanner){
              addItemCart(appDataController);
            }
          }
        }
      }
      else{
      }
    }
    notifyListeners();
  }

  setProducts(Products products){
    this.products=Products.fromMap(products.toMap());
    notifyListeners();
  }
  setInvoiceItem(Products item,AppDataController appDataController,{bool electronicScale = false,})async{

    double taxRate=0.0;
    var rate;
    List<TaxRates> taxRatesList = await _databaseHelper.retrieveTaxRatesFromDb('SELECT * FROM sma_tax_rates WHERE id= "${item.tax_rate}"');
    if(taxRatesList.isNotEmpty){
      if(taxRatesList.last.tax_active==1){
        taxRate=taxRatesList.last.rate/100;
        rate=taxRatesList.last.rate;
      }else{
        taxRate=0;
        rate=0;
      }
    }else{
      taxRate=0;
      rate=0;
    }
    double unitPrice = double.parse(item.price.toString());
    double netUnitPrice = ((unitPrice)/(100+rate))*100;
    double itemTax;
    if(item.tax_method==0) {
      itemTax = (netUnitPrice)*taxRate;
    }else{
      itemTax =unitPrice/100*rate;
      netUnitPrice=unitPrice;
      unitPrice=unitPrice+itemTax;
    }
    if(appDataController.appData.isTobacco){
      unitPrice=unitPrice+unitPrice;
      print("$unitPrice unitPrice");
    }
    List<Categories>categoriesList = await _databaseHelper.retrieveCategoriesFromDb('SELECT * FROM sma_categories where id="${item.category_id}" and isTobacco=1');
    if(categoriesList.isNotEmpty){
      double tobaccoTax=unitPrice*(appDataController.appData.tobaccoTax/100);
      saleItem.rUPrice= netUnitPrice;
      unitPrice=unitPrice+tobaccoTax;
      saleItem.isTobacco= 1;
      sales.isTobacco= 1;
      sales.isTobacco= 1;
    }else{
      saleItem.isTobacco= 0;
    }
    List<Promo> promo = await _databaseHelper.retrievePromoFromDb('SELECT * FROM sma_promo  WHERE date("now") BETWEEN  date(start_date) and  date(end_date) and offer_product_code="${item.code}" and promo_type_id=10');
    print("${promo.length} promo.length");
    if(promo.isNotEmpty){
      double promoDiscount=NumberConverter.convertPriceDouble(promo.first.fixed_off);
      var uPrice = ((unitPrice)/(100+rate))*100;
      netUnitPrice = uPrice - promoDiscount;
      itemTax = netUnitPrice*taxRate;
      unitPrice=netUnitPrice+itemTax;
      print("$uPrice c");
      print("$netUnitPrice netUnitPrice");
      print("$unitPrice unitPrice");
      print("$promoDiscount promoDiscount");
      print("${saleItem.rUPrice} promoDiscount");
      saleItem.item_discount=promoDiscount;
      saleItem.uPrice=uPrice;
      print("${saleItem.uPrice} saleItem.uPrice");
      saleItem.promo_free=promo.first.id;
    }
    itemTax = NumberConverter.convertPriceDoublePost(itemTax);
    netUnitPrice = NumberConverter.convertPriceDoublePost(netUnitPrice);
    unitPrice = NumberConverter.convertPriceDoublePost(unitPrice);
    print("$unitPrice unitPrice");
    saleItem.item_tax= itemTax;
    saleItem.net_unit_price= netUnitPrice;
    saleItem.product_id= item.id;
    saleItem.product_code= item.code;
    saleItem.product_name= item.name;
    saleItem.variants_name= productVariants.name;
    saleItem.second_name= item.second_name;
    saleItem.unit_quantity= 1;
    saleItem.warehouse_code= appDataController.appData.warehouseCode;
    saleItem.warehouse_id= appDataController.appData.warehouseId;
    saleItem.image=item.image;
    saleItem.tax_method=item.tax_method;
    saleItem.unit_name=unitsList.isNotEmpty?unitsList.first.name:"";
    saleItem.tax_rate_id= taxRatesList.isNotEmpty?taxRatesList.first.id:0;
    saleItem.tax= taxRatesList.isNotEmpty?taxRatesList.first.name:"";
    saleItem.discount= 0;
    saleItem.item_discount??= 0.0;
    saleItem.taxRate=taxRate;
    saleItem.rate=rate;
    saleItem.subtotal= unitPrice;
    saleItem.unit_price= unitPrice;
    saleItem.real_unit_price= netUnitPrice;
    saleItem.product_unit_id= item.unit;
    saleItem.product_unit_code= unitsValue.code;
    saleItem.tempPRoductCode= item.code;
    saleItem.product_type= item.type;
    saleItem.operationValue= unitsValue.operation_value;
    saleItem.option_id= productVariants.id;
    saleItem.quantity= saleItem.unit_quantity*double.parse(unitsValue.operation_value==null || unitsValue.operation_value==""?"1":unitsValue.operation_value.toString());
    saleItem.totalQuantity=(saleItem.totalQuantityAll??0)-saleItem.quantity;
    saleItem.category_name=item.category_id;
    if(appDataController.connectCashier.type==2){
      saleItem.new_order_item=1;
    }
    print("${saleItem.unit_price} saleItem.category_name");

    notifyListeners();
  }

  increaseQuantity() {
    for(var item in saleItemsList){
      if (item.product_code.toString() == saleItem.product_code.toString()
          && item.option_id.toString()==saleItem.option_id.toString()) {
        item.unit_quantity++;
        item.quantity= item.unit_quantity*double.parse(item.operationValue==null || item.operationValue==""?"1":item.operationValue.toString());
        item.subtotal=item.unit_price*item.unit_quantity;
        saleItem=item;
      }
    }
    getInvoiceTax();
    notifyListeners();
  }
  Future<bool> setComboItem(Products product,AppDataController appDataController)async {
    if(product.type=="combo"){
      List<ComboItem> comboItemList = await _databaseHelper.retrieveComboItemFromDb('SELECT * FROM sma_combos_items WHERE  product_id = "${product.id}" and type="standard" and quantity_balance<1');
      if(comboItemList.isNotEmpty){
        return false;
      }
    }
    return true;
  }
  bool checkQuantity(AppDataController appDataController){
    if(!appDataController.appData.overselling&& saleItem.product_type=='standard'&&saleItem.totalQuantity<1){
      return true;
    }else{
      if(!appDataController.appData.overselling&&saleItem.product_type=='combo'&&!saleItem.checkQuantityBalance){
        return true;
      }else{
        return false;
      }
    }
  }

  increaseItemQuantity() async{
    saleItem.unit_quantity++;
    saleItem.quantity= saleItem.unit_quantity*double.parse(unitsValue.operation_value==null || unitsValue.operation_value==""?"1":unitsValue.operation_value.toString());
    saleItem.totalQuantity=saleItem.totalQuantityAll-saleItem.quantity;
    if(saleItem.isPromo){
      await setItemPromoQuantity();
    }
    getItemProcess();
    notifyListeners();
  }
  addModifier(int index){
    saleItem.modifiers??=[];
    print("${modifierList[index].price} modifierList[index].price");
    print("${saleItem.unit_price} saleItem.unit_price");
    final modifier = modifierList[index];
    if (saleItem.modifiers!.contains(modifier)) {
      saleItem.modifiers?.remove(modifier);
      saleItem.unit_price=saleItem.unit_price-NumberConverter.convertPriceDouble(modifierList[index].price);
    } else {
      saleItem.modifiers?.add(modifier);
      saleItem.unit_price=saleItem.unit_price+NumberConverter.convertPriceDouble(modifierList[index].price);
    }
    getItemProcess();
    notifyListeners();
  }
  void decreaseModifier(int index) {
    final modifier = modifierList[index];
    if (saleItem.modifiers!.contains(modifier)) {
      modifier.qun -= 1;
      final existing = saleItem.modifiers!.firstWhere((m) => m.id == modifier.id);
      existing.qun = modifier.qun;
//      existing.price=existing.qun*NumberConverter.convertPriceDouble(modifier.price);
      saleItem.unit_price=saleItem.unit_price-NumberConverter.convertPriceDouble(existing.price);
      if (modifier.qun <= 0) {
        saleItem.modifiers!.remove(modifier);
      }
    }
    getItemProcess();
    notifyListeners();
  }

  void increaseModifier(int index) {
    final modifier = modifierList[index];
    if (saleItem.modifiers!.contains(modifier)) {
      modifier.qun ++;
      final existing = saleItem.modifiers!.firstWhere((m) => m.id == modifier.id);
      existing.qun = modifier.qun;
//      existing.price=existing.qun*NumberConverter.convertPriceDouble(modifier.price);
      saleItem.unit_price=saleItem.unit_price+NumberConverter.convertPriceDouble(existing.price);
    }
    getItemProcess();
    notifyListeners();
  }

  increaseItemCartQuantity(index) {
    saleItemsList[index].unit_quantity++;
    saleItemsList[index].quantity= saleItemsList[index].unit_quantity*double.parse(saleItemsList[index].operationValue==null || saleItemsList[index].operationValue==""?"1":saleItemsList[index].operationValue.toString());
    quantityController[index].text="";
    priceController[index].text="";
    getInvoiceTax();
    notifyListeners();
  }

  setItemCartQuantity(index,double value) {
    saleItemsList[index].unit_quantity=value;
    saleItemsList[index].quantity= saleItemsList[index].unit_quantity*double.parse(saleItemsList[index].operationValue==null || saleItemsList[index].operationValue==""?"1":saleItemsList[index].operationValue.toString());
    if(saleItemsList[index].isPromo){

    }
    getInvoiceTax();
    notifyListeners();
  }

  bool checkHighestPriceItem(index,AppDataController appDataController) {
    if(double.parse(saleItemsList[index].subtotal.toString())>appDataController.highestPriceItem){
      return true;
    }else{
      return false;
    }
  }

  setItemQuantity(double value) async{
    saleItem.unit_quantity=value;
    saleItem.quantity= saleItem.unit_quantity*double.parse(unitsValue.operation_value==null || unitsValue.operation_value==""?"1":unitsValue.operation_value.toString());
    saleItem.totalQuantity=saleItem.totalQuantityAll-saleItem.quantity;
    if(saleItem.isPromo){
      await setItemPromoQuantity();
    }
    getItemProcess();
    notifyListeners();
  }

  setItemPromoQuantity() {
    for(var item in saleItem.promoItem!){
      item.unit_quantity=item.free_promo?(saleItem.unit_quantity*item.get_quantity):(saleItem.unit_quantity*item.buy_quantity);
      item.quantity= item.unit_quantity*double.parse(item.operationValue==null || item.operationValue==""?"1":item.operationValue.toString());
      item.totalQuantity=saleItem.totalQuantityAll-saleItem.quantity;
    }
    notifyListeners();
  }

  setCartItemPromoQuantity() {
    for(var item in saleItem.promoItem!){
      item.unit_quantity=item.free_promo?(saleItem.unit_quantity*item.get_quantity):(saleItem.unit_quantity*item.buy_quantity);
      item.quantity= item.unit_quantity*double.parse(item.operationValue==null || item.operationValue==""?"1":item.operationValue.toString());
      item.totalQuantity=saleItem.totalQuantityAll-saleItem.quantity;
    }
    notifyListeners();
  }

  setItemCartPrice(index,double value) {
    saleItemsList[index].unit_price=value;
    getInvoiceTax();
    notifyListeners();
  }

  setItemPrice(double value) {
    saleItem.unit_price=value;
    getItemProcess();
    notifyListeners();
  }

  setItemPriceLiter(double value) {
    itemQuantityController.text="";
    saleItem.subtotal=value;
    saleItem.unit_quantity=saleItem.subtotal/saleItem.unit_price;
    getItemProcess();
    notifyListeners();
  }

  decreaseItemCartQuantity(index)async {
    if (saleItemsList[index].unit_quantity <= 1) {
      await decreaseDiscountFromReturned(index,delete:true);
      if(saleItemsList[index].id!=null){
        saleItemsDeletedList.add(saleItemsList[index].id);
      }
      priceController.removeAt(index);
      quantityController.removeAt(index);
      saleItemsList.removeAt(index);
    } else if (saleItemsList[index].unit_quantity <= 2) {
      saleItemsList[index].unit_quantity = 1;
      quantityController[index].text="";
      priceController[index].text="";
      decreaseDiscountFromReturned(index);
    } else {
      saleItemsList[index].unit_quantity--;
      quantityController[index].text="";
      priceController[index].text="";
      decreaseDiscountFromReturned(index);
    }
    if(index<saleItemsList.length){
      saleItemsList[index].quantity= saleItemsList[index].unit_quantity*double.parse(saleItemsList[index].operationValue==null || saleItemsList[index].operationValue==""?"1":saleItemsList[index].operationValue.toString());
    }
    getInvoiceTax();
    notifyListeners();
  }

  decreaseItemQuantity() async{
    if (saleItem.unit_quantity <= 1) {
      saleItem.unit_quantity=1;
    } else {
      saleItem.unit_quantity--;
      saleItem.quantity= saleItem.unit_quantity*double.parse(unitsValue.operation_value==null || unitsValue.operation_value==""?"1":unitsValue.operation_value.toString());
      saleItem.totalQuantity=saleItem.totalQuantityAll+saleItem.quantity;
    }
    if(saleItem.isPromo){
      await setItemPromoQuantity();
    }
    getItemProcess();
    notifyListeners();
  }

  getItemProcess(){
    double unitPrice = double.parse(saleItem.unit_price.toString());
    double netUnitPrice = ((unitPrice)/(100+saleItem.rate))*100;
    double itemTax = (netUnitPrice)*saleItem.taxRate;
    itemTax = (itemTax * 100).roundToDouble() / 100;
    netUnitPrice = (netUnitPrice * 100).roundToDouble() / 100;
    unitPrice = (unitPrice * 100).roundToDouble() / 100;
    saleItem.unit_price=unitPrice;
    saleItem.item_tax=itemTax*saleItem.unit_quantity;
    saleItem.subtotal=unitPrice*saleItem.unit_quantity;
    saleItem.net_unit_price=netUnitPrice;
    saleItem.quantity= saleItem.unit_quantity*double.parse(unitsValue.operation_value==null || unitsValue.operation_value==""?"1":unitsValue.operation_value.toString());
    notifyListeners();
  }

  deleteFromCart(index)async{
    await decreaseDiscountFromReturned(index,delete:true);
    if(saleItemsList[index].id!=null){
      saleItemsDeletedList.add(saleItemsList[index].id);
    }
    priceController.removeAt(index);
    quantityController.removeAt(index);
    saleItemsList.removeAt(index);
    getInvoiceTax();
    notifyListeners();
  }

  decreaseDiscountFromReturned(index,{bool delete=false}){
    if(sales.isReturned){
      double discount=NumberConverter.convertPriceDoublePost(saleItemsList[index].discount);
      double quantity=NumberConverter.convertPriceDoublePost(saleItemsList[index].unit_quantity);
      double itemDiscount= delete?discount:(discount / quantity);
      saleItemsList[index].discount=NumberConverter.convertPriceDoublePost(saleItemsList[index].discount)-itemDiscount;
      sales.order_discount=NumberConverter.convertPriceDoublePost(NumberConverter.convertPriceDoublePost(sales.order_discount)-itemDiscount);
    }
    notifyListeners();
  }

  addItemCart(AppDataController appDataController)async{
    bool addNewItem=true;
    for(int index=0;index<saleItemsList.length;index++) {
      if(saleItemsList[index].product_code.toString() == saleItem.product_code.toString() && saleItemsList[index].option_id.toString() == saleItem.option_id.toString()) {
        saleItemsList[index]=SaleItems.fromCartMap(saleItem.toCartMap());
        addNewItem=false;
      }
    }

    if(addNewItem){
      print("${saleItem.uPrice} saleItem.uPricesaleItem.uPrice");
      if(appDataController.addDescending!) {
        saleItemsList.add(SaleItems.fromCartMap(saleItem.toCartMap()));
        priceController.add(TextEditingController());
        quantityController.add(TextEditingController());
      }else{
        saleItemsList.insert(0,SaleItems.fromCartMap(saleItem.toCartMap()));
        priceController.insert(0,TextEditingController());
        quantityController.insert(0,TextEditingController());
      }
      for(var item in saleItemsList){
        print("${item.uPrice} saleItem.uPricesaleItem.uPrice");
      }
    }
    getInvoiceTax();
    notifyListeners();
  }

  setShipping(double value){
    sales.shipping=value;
    getInvoiceTax();
    notifyListeners();
  }

  setPctDiscount(){
    if (sales.pctDis == 1) {
      sales.pctDis = 0;
    }else{
      sales.pctDis = 1;
    }
    notifyListeners();
  }

  setDiscount(double value){
    sales.order_discount=value;
    getInvoiceTax();
    notifyListeners();
  }
  setCouponDiscount(double value){
    sales.couponDiscount=value;
    getInvoiceTax();
    notifyListeners();
  }

  setDiscountsButton(value){
    discountController.text=value;
    sales.pctDis = 1;
    notifyListeners();
  }

  setProductVariants(ProductVariants productVariants){
    this.productVariants=productVariants;
    saleItem.variants_name=productVariants.name;
    saleItem.option_id=productVariants.id;
    notifyListeners();
  }

  setProductVariantsPrice({double? updatePrice}){
    double unitPrice = updatePrice ?? NumberConverter.convertPriceDoublePost3(productVariants.price)+ NumberConverter.convertPriceDoublePost3(saleItem.price);
    double netUnitPrice = ((unitPrice)/(100+saleItem.rate))*100;
    double itemTax;
    if(saleItem.tax_method==0) {
      itemTax = (netUnitPrice)*saleItem.taxRate;
    }else{
      itemTax =unitPrice/100*saleItem.rate;
      netUnitPrice=unitPrice;
      unitPrice=unitPrice+itemTax;
    }
    unitPrice = (unitPrice * 100).roundToDouble() / 100;
    saleItem.unit_price=unitPrice;
    getItemProcess();
    notifyListeners();
  }

  getInvoiceTax()async{
    tax=0.0;
    subtotal=0.0;
    sales.total_tax = 0;
    sales.grand_total = 0;
    sales.order_tax =0;
    sales.totalCouponDiscount=0;
    sales.total_discount=0;
    sales.total_tax =0;
    sales.total_items =0;
    sales.order_discount ??= 0.00;
    sales.couponDiscount ??= 0.00;
    double discount = double.parse(sales.order_discount.toString());
    double couponDiscount = double.parse(sales.couponDiscount.toString());
    for(var item in saleItemsList){
      if(item.isPromo){
        for(var items in item.promoItem!) {
          tax +=  (((items.unit_price)/((100+items.rate)/100)) *items.taxRate * items.unit_quantity);
          subtotal +=items.unit_price*items.unit_quantity;
        }
      }
      else{
        tax +=  (((item.unit_price)/((100+item.rate)/100)) *item.taxRate * item.unit_quantity);
        subtotal +=item.unit_price*item.unit_quantity;
      }
    }
    for(var item in saleItemsList){
      double uPrice = ((item.unit_price)/(100+item.rate))*100;
      double totalBeforeTax=subtotal-tax;
      double totalItemPrice = (uPrice*item.unit_quantity);
      print("$totalBeforeTax totalBeforeTax");
      print("$uPrice uPrice");
      print("$totalItemPrice totalItemPrice");
      double? unitPrice, itemTax, netUnitPrice, itemDiscount,itemCouponDiscount=0.0;
      if(item.isPromo){
        for(var items in item.promoItem!) {
          uPrice = ((items.unit_price)/(100+items.rate))*100;
          totalItemPrice = (uPrice*items.unit_quantity);
          if(sales.salesDiscount){
            if(sales.pctDis==1){
              itemDiscount = (totalItemPrice) *discount / 100;
            }else{
              itemDiscount = (totalItemPrice / totalBeforeTax) * discount;
            }
            if(sales.couponPctDis==1){
              itemCouponDiscount = (totalItemPrice) *couponDiscount / 100;
            }else{
              itemCouponDiscount = (totalItemPrice / totalBeforeTax) * couponDiscount;
            }
          }
          else{
            double productItemDiscount = double.parse(items.item_discount.toString());
            if(items.itemPctDis==1){
              itemDiscount = (totalItemPrice) *productItemDiscount / 100;
            }else{
              itemDiscount = productItemDiscount;
            }
          }
          netUnitPrice = totalItemPrice - (itemDiscount+itemCouponDiscount!);
          itemTax = (netUnitPrice)*items.taxRate;
          unitPrice=netUnitPrice+itemTax;
          items.item_tax=itemTax;
          items.net_unit_price=netUnitPrice/items.unit_quantity;
          items.subtotal=double.parse((unitPrice).toString());
          sales.grand_total  += double.parse((netUnitPrice+itemTax).toString());
          sales.total_tax  += double.parse(itemTax.toString());
          sales.total_discount+=itemDiscount;
          sales.totalCouponDiscount+=itemCouponDiscount;
        }
      }
      else{
        if(sales.salesDiscount){
          if(sales.pctDis==1){
            itemDiscount = (totalItemPrice) *discount / 100;
          }else{
            itemDiscount = (totalItemPrice / totalBeforeTax) * discount;
          }
          if(sales.couponPctDis==1){
            itemCouponDiscount = (totalItemPrice) *couponDiscount / 100;
          }else{
            itemCouponDiscount = (totalItemPrice / totalBeforeTax) * couponDiscount;
          }
        }
        else{
          double productItemDiscount = double.parse(item.item_discount.toString());
          if(item.itemPctDis==1){
            itemDiscount = (totalItemPrice) *productItemDiscount / 100;
          }else{
            itemDiscount = productItemDiscount;
          }
        }
        netUnitPrice = totalItemPrice - (itemDiscount+itemCouponDiscount);
        if(netUnitPrice.isNaN){
          netUnitPrice=0.0;
        }
        itemTax = (netUnitPrice)*item.taxRate;
        unitPrice=netUnitPrice+itemTax;
        item.item_tax=itemTax;
        item.discount=itemDiscount+itemCouponDiscount;
        item.item_discount=(itemDiscount+itemCouponDiscount)/item.unit_quantity;
        item.net_unit_price=netUnitPrice/item.unit_quantity;
        item.subtotal=double.parse((unitPrice).toString());
        sales.grand_total  += double.parse((netUnitPrice+itemTax).toString());
        sales.total_tax  += double.parse(itemTax.toString());
        sales.total_discount+=itemDiscount;
        sales.totalCouponDiscount+=itemCouponDiscount;
        print("${item.unit_price} unit_price.item");
        print("${item.subtotal} unit_price.item");
        print("${item.net_unit_price} unit_price.item");
      }
    }
    sales.shipping??=0.0;
    sales.total=sales.grand_total-sales.total_tax;
    sales.grand_total=sales.grand_total+sales.shipping;
    sales.order_tax  = sales.total_tax;
//    invoice.orderDiscount  = invoice.totalDiscount;
    sales.total_items=saleItemsList.length;
    notifyListeners();
  }

  setCategoryIndex(index) {
    categoryIndex = index;
    notifyListeners();
  }

  setProductIndex(index) {
    productIndex = index;
    notifyListeners();
  }

  setReturnInvoice(Sales invoices)async{
    sales = Sales(salesDiscount: true);
    sales=Sales.fromMap(invoices.toMap());
    saleItemsList=await _databaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_sale_items where sale_id='${sales.id}'");
    sales.sale_id=invoices.id;
    sales.id=null;
    sales.isReturned=true;
    sales.returnCredit=invoices.credit;
    sales.returnCredit??=0;
    for(var item in saleItemsList){
      priceController.add(TextEditingController());
      quantityController.add(TextEditingController());
      await setItemInvoiceReturn(item);
    }
    getInvoiceTax();
    notifyListeners();
  }

  setOrderData(AppDataController appDataController,ServerSocket serverSocket,Sales invoices)async{
    sales = Sales(salesDiscount: true);
    sales=Sales.fromMap(invoices.toMap());
    sales.orderEdit=true;
    if(appDataController.connectCashier.type==1){
      if(await NetworkCheckerImplement().getLocalIPAddress()!=''){
        saleItemsList=await serverSocket.getOrderItemsFromServer(appDataController, invoices.id.toString());
      }else{
        saleItemsList=await _databaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_order_items where sale_id='${invoices.id}'");
        List<ResturantTables> restTableList= await _databaseHelper.retrieveResturantTablesFromDb('SELECT * FROM sma_resturant_tables where id ="${sales.table_no}"');
        sales.table_no=restTableList.isNotEmpty?restTableList.first.name:sales.table_no;
      }
      if(saleItemsList.isEmpty){
        List<Sales>  ordersItem = await _databaseHelper.retrieveSalesFromDb(
            "SELECT * FROM sma_orders WHERE reference_no='${invoices.reference_no}'");
        if(ordersItem.isNotEmpty){
          saleItemsList=await _databaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_order_items where sale_id='${ordersItem.first.id}'");
        }
      }
    }else{
      saleItemsList=await sqlServerDatabaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_order_items where order_id='${invoices.id}'");
      List<ResturantTables> restTableList= await sqlServerDatabaseHelper.retrieveResturantTablesFromDb('SELECT * FROM sma_resturant_tables where id =${sales.table_no}');
      sales.table_no=restTableList.isNotEmpty?restTableList.first.name:sales.table_no;
    }
    priceController.length=0;
    quantityController.length=0;
    for(var item in saleItemsList){
      priceController.add(TextEditingController());
      quantityController.add(TextEditingController());
    }
    for(var item in saleItemsList){
      if(item.isTobacco.toString()=="1"){
        item.uPrice=item.unit_price;
        item.rUPrice=item.real_unit_price;
      }
      item.unit_price=NumberConverter.convertPriceDouble(item.subtotal)/NumberConverter.convertPriceDouble(item.unit_quantity);
      if(item.promo_free!=null&&item.promo_free!='null'&&item.promo_free!=''&&item.promo_free.toString()!='0'){
        sales.total_discount=0.00;
      }
      await setItemInvoiceReturn(item);
      print("${item.uPrice} item.item.item,uPrice");
    }
    setOrdersTableData(appDataController,serverSocket);
    getInvoiceTax();
    notifyListeners();
  }

  setOrdersTableData(AppDataController appDataController,ServerSocket serverSocket)async{
   if(rRestTableList.isNotEmpty){
     setOrdersTable(sales);
   }else{
     await getTables(appDataController,serverSocket);
   }
  }
  setOrdersTable(Sales sales){
    List<ResturantTables> resturantTables =rRestTableList.where((test){
      return test.id.toString()==sales.table_id.toString();
    }).toList();
    if(resturantTables.isNotEmpty){
      setRestTable(resturantTables.first);
    }
  }

  setItemInvoiceReturn(SaleItems item)async{
    List<Products> product = await  _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products where code="${item.product_code}" ');
    List<Units> saleUnitsList =await _databaseHelper.retrieveAllUnitsFromDb('SELECT * FROM sma_units WHERE  id = ${item.product_unit_id ?? 0}');
    List<ProductVariants> productVariantsList = await _databaseHelper.retrieveProductVariantsFromDb('SELECT * FROM sma_product_variants where product_id="${item.option_id}"');
    List<WarehousesProducts> warehousesProductsList = await _databaseHelper.retrieveWarehousesProductsFromDb('SELECT * FROM sma_warehouses_products WHERE  product_id = "${item.id}"');
    item.totalQuantityAll = warehousesProductsList.isNotEmpty ? warehousesProductsList.first.quantity??0 : 0;
    item.unit_name=saleUnitsList.isNotEmpty?saleUnitsList.first.name:"";
    item.totalQuantity=item.totalQuantityAll-item.quantity;
    if(product.isNotEmpty){
      double taxRate=0.0,rate=0.0;
      List<TaxRates> taxRatesList = await _databaseHelper.retrieveTaxRatesFromDb('SELECT * FROM sma_tax_rates WHERE id= "${item.tax_rate_id}"');
      if(taxRatesList.isNotEmpty){
        if(taxRatesList.last.tax_active==1){
          taxRate=taxRatesList.last.rate/100;
          rate=NumberConverter.convertPriceRate(taxRatesList.last.rate);
        }else{
          taxRate=0;
          rate=0;
        }
      }else{
        taxRate=0;
        rate=0;
      }
      if(productVariantsList.isNotEmpty){
        item.variants_name=productVariantsList.first.name;
      }
      item.second_name=product.first.second_name;
      item.tax_method=product.first.tax_method;
      item.taxRate=taxRate;
      item.rate=rate;
      item.image=product.first.image;
    }
    notifyListeners();
  }

  setItemBarIndex(index) {
    indexItemBar = index;
    notifyListeners();
  }
  setTabIndex(index) {
    indexTab = index;
    notifyListeners();
  }
  setInvoiceCredit(Sales invoices)async{
    sales = Sales(salesDiscount: true);
    sales=Sales.fromMap(invoices.toMap());
    sales.creditPayment=sales.credit;
    saleItemsList=await _databaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_sales where sale_id='${sales.id}'");
    sales.isCredit=true;
    for(var item in saleItemsList){
      priceController.add(TextEditingController());
      quantityController.add(TextEditingController());
      await setItemInvoiceReturn(item);
    }
    notifyListeners();
  }

  setUnits(Units units) {
    unitsValue = units;
    if(unitsValue.groupPrice!=null){
      saleItem.unit_price=unitsValue.groupPrice;
    }else{
      saleItem.quantity= saleItem.unit_quantity*double.parse(unitsValue.operation_value==null || unitsValue.operation_value==""?"1":unitsValue.operation_value.toString());
      saleItem.unit_price=saleItem.unit_price*saleItem.quantity;
      saleItem.totalQuantity=saleItem.totalQuantityAll-saleItem.quantity;
    }
    getItemProcess();
    notifyListeners();
  }

  Future<void> setPromoData({required Promo promo,required BuildContext context,required AppDataController appDataController})async{
    promoItem = SaleItems();
    if(promo.promo_type_id.toString()=="3"){
      await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: true,discount: false);
      await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: false,discount: false);
    }
    else if(promo.promo_type_id.toString()=="4") {
      promo.percentage_off ??= 0;
      String percentage_off = promo.percentage_off.toString();
      String percentage = percentage_off.substring(percentage_off.length - 1);
      promo.percentage_off = percentage == "%" ?
      int.parse(percentage_off.substring(0, percentage_off.length - 1)) :
      int.parse(promo.percentage_off.toString());
      await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: true,discount: true);
    }
    else if(promo.promo_type_id.toString()=="7"){
      List<PromoDetails> promoProduct = await _databaseHelper.retrievePromoDetailsFromDb('SELECT * FROM sma_promo_details WHERE  promo_id="${promo.id}"');
      for (var index = 0; index < promoProduct.length+1; index++) {
        if(index==promoProduct.length){
          await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: false,discount: false);
        }else{
          var item = promoProduct[index];
          await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: true,discount: false,promoDetails: item);
        }
      }

      // await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: false,discount: false);
    }
    else if(promo.promo_type_id.toString()=="8"){
      promo.percentage_off ??= 0;
      String percentage_off = promo.percentage_off.toString();
      String percentage = percentage_off.substring(percentage_off.length - 1);
      promo.percentage_off = percentage == "%" ?
      int.parse(percentage_off.substring(0, percentage_off.length - 1)) :
      int.parse(promo.percentage_off.toString());
      List<PromoDetails> promoProduct = await _databaseHelper.retrievePromoDetailsFromDb('SELECT * FROM sma_promo_details WHERE  promo_id="${promo.id}"');
      for(var item in promoProduct){
        await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: true,discount: true,promoDetails: item);
      }
    }
    else if(promo.promo_type_id.toString()=="9"){
      List<PromoDetails> promoProduct = await _databaseHelper.retrievePromoDetailsFromDb('SELECT * FROM sma_promo_details WHERE promo_id="${promo.id}"');
      Products lowestPriceProduct=await getLowestPrice(promoProduct);
      for (var item in promoProduct) {
        if(lowestPriceProduct.code.toString()==item.offer_product_code.toString()){
          promo.offer_product_code=lowestPriceProduct.code;
          promo.free_product_code=lowestPriceProduct.code;
          await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: false,discount: false);
        }else{
          await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: true,discount: false,promoDetails: item);
        }
      }
    }
    else if(promo.promo_type_id.toString()=="10"){
      promo.fixed_off =NumberConverter.convertPriceDouble(promo.fixed_off);
      promo.percentage_off=promo.fixed_off;
      await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: true,discount: true,fixedDiscount: true,fixedOff: promo.fixed_off);
    }
    else if(promo.promo_type_id.toString()=="11"){
      promo.fixed_off =NumberConverter.convertPriceDouble(promo.fixed_off);
      promo.percentage_off=promo.fixed_off;
      print("${promo.percentage_off} promo.percentage_off");
      List<PromoDetails> promoProduct = await _databaseHelper.retrievePromoDetailsFromDb('SELECT * FROM sma_promo_details WHERE  promo_id="${promo.id}"');
      List<PromoDetails> promoProducts=await getDiscountPromoPrice(promoProduct,appDataController,promo.fixed_off);
      for(var item in promoProducts){
        await setOfferPromoItem(context:context,appDataController: appDataController,promo:promo ,offer: true,discount: true,promoDetails: item,fixedDiscount: true,fixedOff: item.itemDiscount??0.0);
      }
    }
    print("${promo.percentage_off} promo.percentage_off");
    await setPromoDataCart(promo);
    notifyListeners();
  }
  setOrderTypeValue(DropDownModel2 downModel2){
    orderTypeValue=downModel2;
    notifyListeners();
  }

  getLowestPrice(List<PromoDetails> promoProduct)async{
    List<Products> products=[];
    for (var item in promoProduct) {
      List<Products> promoProducts=await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products WHERE code = "${item.offer_product_code}";');
      if(promoProducts.isNotEmpty){
        products.add(promoProducts.first);
      }
    }
    return getLowestPriceProduct(products);
  }
  getDiscountPromoPrice(List<PromoDetails> promoProduct,AppDataController appDataController,double fixedDiscount)async{
    double tax=0.0,subtotal=0.0;
    List<SaleItems> products=[];
    for (var item in promoProduct) {
      List<Products> promoProducts=await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products WHERE code = "${item.offer_product_code}";');
      if(promoProducts.isNotEmpty){
        Products productItem =promoProducts.first;
        await setInvoiceItem(productItem,appDataController);
        products.add(SaleItems.fromCartMap(saleItem.toCartMap()));
      }
    }
    for(var items in products) {
      tax +=  (((items.unit_price)/((100+items.rate)/100)) *items.taxRate * items.unit_quantity);
      subtotal +=items.unit_price*items.unit_quantity;
    }
    double totalBeforeTax=subtotal-tax;
    for(var items in products) {
      double uPrice = ((items.unit_price)/(100+items.rate))*100;
      double totalItemPrice = (uPrice*items.unit_quantity);
      items.item_discount = (totalItemPrice / totalBeforeTax) * fixedDiscount;
    }
    for(var items in promoProduct) {
      List<SaleItems> productsIt =products.where((element) => element.product_code.toString()==items.offer_product_code.toString()).toList();
      if(productsIt.isNotEmpty){
        items.itemDiscount=productsIt.first.item_discount;
      }
    }
    return promoProduct;
  }

  Products? getLowestPriceProduct(List<Products> products) {
    if (products.isEmpty) {
      return null;
    }

    Products lowestPriceProduct = products[0];

    for (int i = 1; i < products.length; i++) {
      if (products[i].price < lowestPriceProduct.price) {
        lowestPriceProduct = products[i];
      }
    }
    return lowestPriceProduct;
  }

  setOfferPromoItem({required Promo promo,PromoDetails? promoDetails,required BuildContext context,required AppDataController appDataController,required bool offer,required bool discount,bool fixedDiscount=false,double fixedOff=0.0})async{
    List<Products> promoProducts=await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products WHERE code = "${promoDetails!=null?promoDetails.offer_product_code:offer?promo.offer_product_code??0:promo.free_product_code??0}";');
    for(var item in promoProducts){
      item.price=offer?item.price:discount?item.price:0.00;
      double itemDiscount = fixedDiscount?fixedOff:discount?(double.parse(item.price.toString())) * promo.percentage_off / 100:0.0;
      item.price =discount?(double.parse(item.price.toString()) - itemDiscount):item.price;
      await setProductData(context:context,appDataController: appDataController,products:item ,addDirectly: true,promo: true);
      promo.get_quantity??=1;
      promo.buy_quantity??=1;
      saleItem.get_quantity=promo.get_quantity;
      saleItem.buy_quantity=promo.buy_quantity;
      saleItem.free_promo= !offer && !discount ?true:false;
      await setItemQuantity(double.parse(offer?promo.buy_quantity.toString():promo.get_quantity.toString()));
      saleItem.promo_percentageOff=promo.percentage_off;
      saleItem.promo_free=promo.id;
      saleItem.promo_type=promo.promo_type_id.toString();
      saleItem.promoItem ??= [];
      promoItem.promoItem ??= [];
      promoItem.promoItem!.add(SaleItems.fromCartMap(saleItem.toCartMap()));
    }
    notifyListeners();
  }
  setPromoDataCart(Promo promo)async{
    await restDataItem();
    saleItem=SaleItems.fromCartMap(promoItem.toCartMap());
    saleItem.product_name=promo.promo_name;
    saleItem.image=promo.promo_image;
    saleItem.promo_free=promo.id;
    saleItem.quantity=1;
    saleItem.unit_quantity=1;
    saleItem.unit_name="عرض";
    saleItem.unit_price=0;
    saleItem.net_unit_price=0;
    saleItem.item_tax=0;
    saleItem.subtotal=0;
    saleItem.totalQuantityAll=0;
    saleItem.totalQuantity=0;
    saleItem.rate=0;
    saleItem.taxRate=0;
    saleItem.isPromo=true;
    saleItem.promo_percentageOff=promo.percentage_off;
    saleItem.promo_type=promo.promo_type_id.toString();
    saleItem.product_code="${promo.id} ${promo.promo_name} ${saleItem.promoItem!=null?saleItem.promoItem!.length:saleItemsList.length}";
    if(saleItem.promoItem!=null){
      for(var item in saleItem.promoItem!){
        saleItem.unit_price += item.unit_price;
        saleItem.net_unit_price += item.net_unit_price;
        saleItem.item_tax += item.item_tax;
        saleItem.subtotal += item.subtotal;
      }
    }
  }
  restDataItem(){
    unitsList = [];
    productVariantsList = [];
    productVariants=ProductVariants();
    unitsValue = Units();
    saleItem = SaleItems();
    itemEditPriceController.text = "";
    itemPriceController.text = "";
    itemQuantityController.text = "";
    notifyListeners();
  }

  restData(){
    sales = Sales(salesDiscount: true);
    saleItem = SaleItems();
    priceController = [];
    quantityController = [];
    orderItemsList = [];
    saleItemsList = [];
    saleItemsDeletedList = [];
    notController.text = "";
    couponsController.text = "";
    orderTypeValue=orderTypeList.first;
    restTable=ResturantTables();
    notifyListeners();
  }
  setInvoiceOrderData(){
    sales.table_id=restTable.id;
    sales.table_no=restTable.name;
    sales.table_name=restTable.name;
    sales.emp_id=restEmp.id;
    sales.dept=dept.id;
    notifyListeners();
  }



  setNote({String? not}){
    if(not!=null){
      notController.text=not;
    }else{
      sales.note=notController.text;
    }
  }
  setProductNote(String not){
    saleItem.comment=not;
    notifyListeners();
  }

  setDateEnd(date){
    dateEnd =date;
    notifyListeners();
  }

  setDept(Dept index) {
    dept = index;
    notifyListeners();
  }

  setCustomer(Companies index,{CustomerController? customerController,AppDataController? appDataController}) async{
    if(customerController!=null){
      List<Companies> results =[];
      if(customerController.customerList.isNotEmpty){
        results=customerController.customerList.where((user) => user.id.toString().toLowerCase()==appDataController!.appData.defaultCustomerId.toString().toLowerCase()).toList();
      }else{
        results=await _databaseHelper.retrieveCompaniesFromDb('SELECT * FROM sma_companies where id ="${appDataController!.appData.defaultCustomerId.toString()}" AND hide_in_pos=0');
      }
      if(results.isNotEmpty){
        customerValue=results.first;
      }else{
        customerValue.id = appDataController!.appData.defaultCustomerId;
        customerValue.company="Default";
        customerValue.price_group_id=appDataController.appData.defaultPriceGroupId;
      }
    }else{
      if(customerValue!=index){
        setCouponAdd(false);
        setCouponStart(false);
        sales.couponCode = null;
        couponsController.text = '';
        sales.couponAdd = false;
        sales.couponPctDis =0;
      }
      customerValue=index;
    }
    notifyListeners();
  }
  setRestTable(ResturantTables rest) {
    restTable = rest;
    notifyListeners();
  }
  restRestTable() {
    restTable = ResturantTables();
    sales.table_id=null;
    sales.table_no=null;
    sales.table_name=null;
    sales.dept=null;
    sales.emp_id=null;
    notifyListeners();
  }

  Future<int> getCouponData({
    required String coupon,
    required AppDataController appDataController,
  })async {
    int status = 1;
    List<Coupons> couponsList = await _databaseHelper.retrieveCouponsFromDb('SELECT * FROM sma_coupons a,sma_coupons_code b where b.coupon_id=a.id and b.coupon_code="$coupon" and date("now") BETWEEN  date(a.coupon_start_date) and  date(a.coupon_expiry_date) and customer="${customerValue.company}"');
    if (couponsList.isNotEmpty) {
      Coupons coupons = couponsList.first;
      if (coupons.usageLimit.toString() == "0") {
        status=await couponProcess(
          coupon: coupon,
          coupons: coupons,
          appDataController: appDataController,
        );
      } else {
        if (await NetworkCheckerImplement().isConnected) {
          PostApiController postApiController = PostApiController();
          await postApiController.setDataPostApi(
              appDataController: appDataController);
          ResponseCoupon responseCoupon = await postApiController
              .postCheckCoupon(
              couponCode: coupon,
              customerId: customerValue.id.toString(),
              customer: customerValue.company.toString());
          if (responseCoupon.status.toString() != 'false') {
            coupons=responseCoupon.coupon!;
            status=await couponProcess(
              coupon: coupon,
              coupons: coupons,
              appDataController: appDataController,
            );
          }else{
            status = 4;
          }
        }else{
          status = 0;
        }
      }
    } else {
      status = 4;
    }
    return status;
  }

  Future<int> couponProcess({
    required String coupon,
    required Coupons coupons,
    required AppDataController appDataController,
  })async {
    int status = 1;
    int maximumAmount = await priceStatus(price: NumberConverter.convertPriceDouble(coupons.maximumAmount), type: 1);
    int minimumAmount = await priceStatus(price: NumberConverter.convertPriceDouble(coupons.minimumAmount), type: 2);
    if (minimumAmount == 1 && maximumAmount == 1) {
      List<CouponsCategories> couponsCategories = await _databaseHelper.retrieveCouponsCategoriesFromDb('SELECT * FROM sma_coupons_products where coupon_id="${coupons.id}"');
      List<CouponsProducts> couponsProducts = await _databaseHelper.retrieveCouponsProductsFromDb('SELECT * FROM sma_coupons_categories where coupon_id="${coupons.id}"');
      List<SaleItems> invoiceItemsList = [];
      if (couponsProducts.isEmpty && couponsCategories.isEmpty) {
        sales.couponPctDis = coupons.discountType == 'fixed' ? 0 : 1;
        setCouponDiscount(NumberConverter.convertPriceDouble(coupons.couponAmount));
        sales.couponCode = coupon;
        sales.couponAdd = true;
      } else {
        for (var item in couponsCategories) {
          List<SaleItems> invoiceItems = saleItemsList.where((element) =>
          element.category_name.toString() == item.categoryId.toString())
              .toList();
          for (var items in invoiceItems) {
            invoiceItemsList.add(items);
          }
        }
        for (var item in couponsProducts) {
          List<SaleItems> invoiceItems = saleItemsList.where((element) =>
          element.product_code.toString() == item.productCode.toString())
              .toList();
          for (var items in invoiceItems) {
            invoiceItemsList.add(items);
          }
        }
        await setItemDiscountCoupon(invoiceItems: invoiceItemsList);
        sales.couponCode = coupon;
        sales.couponAdd = true;
      }
    } else {
      status = minimumAmount == 2 ? 2 : maximumAmount == 2 ? 3 : 1;
    }
    return status;
  }


  Future<int>priceStatus({
  required double price,
  required int type,
  })async {
  int status = 1;
  if(price>0){
    if(type==1){
      if(getGrandTotal()>price){
        status= 2;
      }
    }else{
      if(getGrandTotal()<price){
        status= 2;
      }
    }
  }
  return status;
}
  Future<void>setItemDiscountCoupon({
  required List<SaleItems> invoiceItems
  }) async{
    sales.salesDiscount=false;
    for(var item in invoiceItems){

    }
    notifyListeners();
  }
  setRestEmpTypes(ResturantEmpTypes rest) {
    restEmpTypes = rest;
    notifyListeners();
  }
  setCouponStart(bool value) {
    couponStart = value;
    notifyListeners();
  }
  setCouponAdd(bool value) {
    sales.couponAdd = value;
    notifyListeners();
  }

  setRestEmp(ResturantEmp rest) {
    restEmp = rest;
    notifyListeners();
  }
  getGrandTotal(){
    return sales.grand_total>sales.returnCredit?
    (sales.grand_total-sales.returnCredit):0.0;
  }
  getGrandTotalDiscount(double discount){
    return getGrandTotal()*discount/100;
  }

  getDept(AppDataController appDataController,ServerSocket serverSocket,{bool isCart=false})async{
    if(!appDataController.hideTable){
    if(appDataController.connectCashier.type==1) {
      deptList = await _databaseHelper.retrieveDeptFromDb('SELECT * FROM sma_dept');
    }else{
      try{
        deptList = await sqlServerDatabaseHelper.retrieveDeptFromDb('SELECT * FROM sma_dept');
      }catch(e){
        deptList = await _databaseHelper.retrieveDeptFromDb('SELECT * FROM sma_dept');
      }
    }
    restEmpTypesList=await _databaseHelper.retrieveResturantEmpTypesFromDb('SELECT * FROM sma_resturant_emp_types ');
    dept=restEmpTypesList.isNotEmpty?deptList.first:Dept();
    restEmpTypes=restEmpTypesList.isNotEmpty?restEmpTypesList.first:ResturantEmpTypes();
    await getTables(appDataController,serverSocket);
    await getEmployee();
//    restTable=isCart?ResturantTables():rRestTableList.isNotEmpty?rRestTableList.first:ResturantTables();
    restEmp=restEmpList.isNotEmpty?restEmpList.first:ResturantEmp();
    }
    notifyListeners();
  }

  getTables(AppDataController appDataController,ServerSocket serverSocket,{bool allTable=false})async{
    try{
    loading=true;
    if(appDataController.connectCashier.type==1){
      await serverSocket.getTablesFromServer(appDataController, {});
      rRestTableList= await _databaseHelper.retrieveResturantTablesFromDb(allTable?'SELECT * FROM sma_resturant_tables':'SELECT * FROM sma_resturant_tables where dept ="${dept.id}"');
    }else{
      rRestTableList= await sqlServerDatabaseHelper.retrieveResturantTablesFromDb(allTable?'SELECT * FROM sma_resturant_tables':'SELECT * FROM sma_resturant_tables where dept =${dept.id}');
      print("${rRestTableList.length} rRestTableList.length");
    }
    loading=false;
    }catch(e){
      loading=false;
      print("$e getTables");
    }
    notifyListeners();
  }

  setDefaultTable(AppDataController appDataController){
    if(appDataController.resturantTables.id!=null){
      restTable=appDataController.resturantTables;
    }
    notifyListeners();
  }

  getEmployee()async{
    restEmpList= await _databaseHelper.retrieveRestEmpFromDb('SELECT * FROM sma_resturant_emp where emp_type ="${restEmpTypes.id??1}" ');
    notifyListeners();
  }

  setFavorite(bool value){
    favorite=value;
    notifyListeners();
  }
  void changeHomeState(HomeState state) {
    homeState = state;
    notifyListeners();
  }
  compareOrders(bool sqlServerDb)async{
    print("${orderItemsList.length} orderItemsList");
    orderItemsList=[];
    final orderLists=sqlServerDb?await sqlServerDatabaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_order_items where order_id='${sales.id}'"):
    await _databaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_order_items where sale_id='${sales.id}'");
    List<SaleItems>saleItemsList=this.saleItemsList.map((e) => SaleItems.fromMap(e.toMap())).toList();
    for(var item in saleItemsList){
      final saleItemList=orderLists.where((element) => element.product_code.toString()==item.product_code.toString()).toList();
      if(saleItemList.isNotEmpty){
        if(NumberConverter.convertPriceDouble(item.unit_quantity)-NumberConverter.convertPriceDouble(saleItemList.first.unit_quantity)!=0){
          item.unit_quantity=NumberConverter.convertPriceDouble(item.unit_quantity)-NumberConverter.convertPriceDouble(saleItemList.first.unit_quantity);
          item.unit_price=NumberConverter.convertPriceDouble(item.unit_price)-NumberConverter.convertPriceDouble(saleItemList.first.unit_price);
          item.subtotal=NumberConverter.convertPriceDouble(item.subtotal)-NumberConverter.convertPriceDouble(saleItemList.first.subtotal);
          orderItemsList.add(item);
        }
      }else{
        orderItemsList.add(item);
      }
    }
    notifyListeners();
  }

  void listClick(GlobalKey widgetKey) async {
    try{

      await runAddToCartAnimation(widgetKey);
    }catch(e){
    }
    notifyListeners();
  }
  void listClick2(GlobalKey widgetKey) async {
    try{

    }catch(e){
    }
    notifyListeners();
  }
}
