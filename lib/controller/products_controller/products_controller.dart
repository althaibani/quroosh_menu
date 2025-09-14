import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/categories.dart';
import 'package:quroosh_menu/model/database/database_model/drop_down_model.dart';
import 'package:quroosh_menu/model/database/database_model/units.dart';
import 'package:quroosh_menu/model/database/database_model/warehouses_products.dart';
import 'package:flutter/cupertino.dart';
import '../../model/database/database_model/products.dart';
import '../../model/database/database_model/promo.dart';
import '../../model/database/database_model/tax_rates.dart';



class ProductsController with ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  ScrollController categoriesScroll = ScrollController();
  final TextEditingController filterController = TextEditingController();
  final TextEditingController filterCategoriesController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController nameEController = TextEditingController();
  final TextEditingController codController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  TaxRates taxRates=TaxRates();
  List<TaxRates> taxRatesList=[];
  Units units=Units();
  List<Units> unitsList=[];
  Units saleUnit=Units();
  List<Units> saleUnitList=[];
  List<DropDownModel> taxMethodList=[
    DropDownModel(id: 0,name: LocaleKeys.Tax_included.tr()),
    DropDownModel(id: 1,name: LocaleKeys.Tax_Exclusive.tr())
  ];
  Categories categories=Categories();
  Categories subcategory=Categories();
  Categories supCategories=Categories();
  late DropDownModel taxMethod=taxMethodList.first;
  bool loading = true,hideImage=false;
  int offset = 0;
  int offsetPromo = 0;
  int indexColorsTab=1;
  bool loadingP = true;
  bool loadingPromo = true;
  bool promotions = false;
  bool hideCategoriesSearch = false;
  int offsetP = 0;
  Products products=Products();
  List<Categories> categoriesList = [];
  List<Categories> _categoriesList = [];
  List<Categories> supCategoriesList = [];
  List<Categories> _supCategoriesList = [];
  List<Products> _productsList = [];
  List<Products> productsList = [];
  List<Products> productsListFilter = [];
  List<Promo> promoList = [];
  List<Promo> _promoList = [];
  List<Promo> promoListFilter = [];

  addNewProduct(AppDataController appDataController)async{
    products.code=codController.text.toString().trim();
    products.second_name=nameEController.text.toString().trim();
    products.name=nameController.text.toString().trim();
    products.price=priceController.text.toString().trim();
    products.category_id=categories.id;
    products.subcategory_id=subcategory.id;
    products.unit=units.id;
    products.sale_unit=saleUnit.id??saleUnit.id;
    products.api=0;
    products.image="https://cpe-soft.com/assets/uploads/no_image.png";
    products.tax_method=taxMethod.id;
    products.tax_rate=taxRates.id;
    products.warehouse=appDataController.appData.warehouseId;
    int id=await _databaseHelper.insertToTableDB("sma_products", products.toMap());
    WarehousesProducts warehousesProducts=WarehousesProducts(warehouse_code: appDataController.appData.warehouseCode,warehouse_id: appDataController.appData.warehouseId,
    product_id:id,code: products.code,quantity: 0,avg_cost: "0" );
    await _databaseHelper.insertToTableDB("sma_warehouses_products", warehousesProducts.toMap());
  }

  Future<bool> codeFound() async {
    String code=codController.text.toString().trim();
    List product = await _databaseHelper.retrieveAllProductsFromDb("SELECT id FROM sma_products where code='$code' ");
    if(product.isNotEmpty){
      return true;
    }else{
      return false;
    }
  }

restData(){
  priceController.text='';
  codController.text='';
  nameEController.text='';
  nameController.text='';
   notifyListeners();
}


  getBestSeller(CartController cartController)async{
     _productsList= await _databaseHelper.retrieveAllProductsFromDb(
         '''
        SELECT b.*
FROM sma_sale_items a
INNER JOIN sma_products b ON b.code = a.product_code
INNER JOIN sma_sales c ON c.id = a.sale_id
WHERE c.customer = '${cartController.customerValue.company}'
  AND a.unit_quantity > 0
GROUP BY a.product_name, a.product_id
ORDER BY SUM(a.unit_quantity) DESC
LIMIT 15;

        '''
     );
    productsList=_productsList;
    productsListFilter=_productsList;
    print("${_productsList.length} _productsList.length");
    notifyListeners();
  }

  fetchProductsData(AppDataController appDataController,paraOffset,categei,{bool isFavorite=false,bool allProducts=false,bool isSub=false}) async {
    loadingP = true;
    List<Products> products = await _databaseHelper.retrieveAllProductsFromDb(isFavorite?
    'SELECT DISTINCT a.* FROM sma_products a,sma_warehouses_products b '
        'WHERE a.code=b.code and a.hide_pos=0 and b.warehouse_id="${appDataController.appData.warehouseId}" '
        'and a.isFavorite=1  LIMIT 100 OFFSET $paraOffset;':
        allProducts?'SELECT DISTINCT a.*'
        ' FROM sma_products a, sma_categories b, sma_warehouses_products c'
        ' WHERE a.category_id = b.id'
        ' AND b.hide_pos = 0'
        ' AND a.code = c.code '
        ' AND a.hide_pos = 0'
        ' AND c.warehouse_id = "${appDataController.appData.warehouseId}"'
        ' ORDER BY a.id'
        ' LIMIT 100 OFFSET $paraOffset;':

        !isSub?'SELECT DISTINCT a.* FROM sma_products a, sma_warehouses_products b WHERE a.code = b.code AND a.hide_pos = 0 AND   b.warehouse_id = "${appDataController.appData.warehouseId}" AND category_id = "$categei" LIMIT 100 OFFSET $paraOffset;'
            :'SELECT DISTINCT a.*, a.category_id FROM sma_products a JOIN sma_warehouses_products b ON a.code = b.code WHERE a.hide_pos = 0 AND b.warehouse_id = "${appDataController.appData.warehouseId}" AND (a.category_id = "$categei" OR a.subcategory_id = "$categei") LIMIT 100 OFFSET $paraOffset;'
      //'SELECT  a.* FROM sma_products a,sma_warehouses_products b WHERE a.id=b.product_id and a.hide_pos=0 and b.warehouse_id="${appDataController.appData.warehouseId}"  and category_id = "$categei" LIMIT 100 OFFSET $paraOffset;'
    );
    _productsList=_productsList+products;
    productsListFilter=_productsList;
    for(int i=paraOffset;i<paraOffset+100;i++){
      if(i<_productsList.length) {
          productsList.add(_productsList[i]);
      }
    }
    int localOffset = paraOffset + 100;
    loadingP = false;
    offsetP = localOffset;
    notifyListeners();
  }
  fetchPromoData(paraOffset) async {
    loadingPromo = true;
    List<Promo> promo = await _databaseHelper.retrievePromoFromDb('SELECT * FROM sma_promo  WHERE date("now") BETWEEN  date(start_date) and  date(end_date) ORDER BY id DESC LIMIT 100 OFFSET $paraOffset');
    _promoList=_promoList+promo;
    promoListFilter=_promoList;
    for(int i=paraOffset;i<paraOffset+100;i++){
      if(i<_promoList.length) {
        promoList.add(_promoList[i]);
      }
    }
    int localOffset = offsetPromo + 100;
    loadingPromo = false;
    offsetPromo = localOffset;
    notifyListeners();
  }

  fetchDataFFavorite() async {
    _productsList = await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products WHERE isFavorite = 1 AND hide_pos=0 ;');
    productsListFilter=_productsList;
    productsList=_productsList;
    notifyListeners();
  }
  fetchCategories(AppDataController appDataController,{bool inProduct=false,bool allProducts=false,bool isFavorite=false}) async {
    categoriesList = await _databaseHelper.retrieveCategoriesFromDb('SELECT * FROM sma_categories c WHERE c.hide_pos = 0 AND c.parent_id = 0 AND EXISTS ( SELECT 1 FROM sma_products p WHERE p.category_id = c.id);');
    fetchPromoData(0);

    if(categoriesList.isNotEmpty){
      await setSupCategoriesList(Categories.fromMap(categoriesList.first.toMap()));
      categories=Categories.fromMap(categoriesList.first.toMap());
    }

    if(!inProduct){await fetchProductsData(appDataController,offsetP,categoriesList.isNotEmpty?categoriesList.first.id:0,allProducts: allProducts,isFavorite:isFavorite);}else{
      categories=categoriesList.isNotEmpty?categoriesList.first:Categories();
    }
    _categoriesList=categoriesList;
    notifyListeners();
  }
  getTaRate() async {
    taxRatesList = await _databaseHelper.retrieveTaxRatesFromDb('SELECT * FROM sma_tax_rates ');
    List<TaxRates> ratesList=taxRatesList.where((element) => element.rate.toString().toLowerCase().contains("15")).toList();
    taxRates=ratesList.isNotEmpty?ratesList.first:taxRatesList.isNotEmpty?
    taxRatesList.first:TaxRates();
    notifyListeners();
  }
  setSupCategoriesList(Categories categories)async{
    supCategoriesList = await _databaseHelper.retrieveCategoriesFromDb('SELECT * FROM sma_categories c WHERE c.hide_pos = 0 AND c.parent_id = "${categories.id}" AND EXISTS ( SELECT 1 FROM sma_products p WHERE p.category_id = c.id OR p.subcategory_id = c.id );');
    _supCategoriesList=supCategoriesList;
    notifyListeners();
  }
  setSupCategories(Categories categories)async{
    offsetP = 0;
    _productsList.length=0;
    productsListFilter.length=0;
    productsList.length=0;
    supCategories=categories;
    notifyListeners();
  }
  getUnits() async {
    unitsList = await _databaseHelper.retrieveAllUnitsFromDb('SELECT * FROM sma_units ');
    List<Units> unitList=unitsList.where((element) => element.name.toString().toLowerCase().contains("حبة")).toList();
    units=unitList.isNotEmpty?unitList.first:unitsList.isNotEmpty?
    unitsList.first:Units();
    notifyListeners();
  }
  setHideImage(bool value)  {
    hideImage=value;
    notifyListeners();
  }
  setIndexColorsTab(int value)  {
    indexColorsTab=value;
    notifyListeners();
  }

  setDataCategories(Categories categories){
    offsetP = 0;
    _productsList.length=0;
    productsListFilter.length=0;
    productsList.length=0;
    this.categories=categories;
    notifyListeners();
  }
  void scrollToRight() {
    categoriesScroll.animateTo(
      categoriesScroll.position.maxScrollExtent,
      duration: Duration(milliseconds: 500),
      curve: Curves.ease,
    );
    notifyListeners();
  }
  void scrollToLift() {
    categoriesScroll.animateTo(
      categoriesScroll.position.minScrollExtent,
      duration: Duration(milliseconds: 500),
      curve: Curves.ease,
    );
    notifyListeners();
  }
  setTaxRates(TaxRates taxRates){
    this.taxRates=taxRates;
    notifyListeners();
  }
  setTaxMethod(DropDownModel taxMethod){
    this.taxMethod=taxMethod;
    notifyListeners();
  }
  setCategories(Categories categories){
    this.categories=categories;
    notifyListeners();
  }
  setSubCategories(Categories subcategory){
    this.subcategory=subcategory;
    notifyListeners();
  }

  setUpdateProductPrice(double price,code)async{
    var updateItem={
      "price":price,
      "updated":0
    };
    await _databaseHelper.updateTableData("sma_products", updateItem, 'code = ?',[code]);
    productsList.map((product) {
      if (product.code.toString() == code.toString()) {
        product.price = price;
      }
      return product;
    }).toList();
    productsListFilter.map((product) {
      if (product.code.toString() == code.toString()) {
        product.price = price;
      }
      return product;
    }).toList();
    _productsList.map((product) {
      if (product.code.toString() == code.toString()) {
        product.price = price;
      }
      return product;
    }).toList();
    notifyListeners();
  }

  setUnits(Units units){
    this.units=units;
    notifyListeners();
  }
  setSaleUnit(Units saleUnit){
    this.saleUnit=saleUnit;
    notifyListeners();
  }

  addToFavorite(Products product) async {
    product.isFavorite==1?
    product.isFavorite=0:product.isFavorite=1;
    var updateItem={
      "isFavorite":"${product.isFavorite}",
    };
    await _databaseHelper.updateTableData("sma_products", updateItem, 'id = ?',[product.id]);
    notifyListeners();
  }
  void productsFilter(String enteredKeyword,AppDataController appDataController) async{
    List<Products> results = [];
    if (enteredKeyword.isEmpty) {
      results = productsListFilter;
    } else {
      results = productsListFilter
          .where((user) {
        return
          user.name.toLowerCase().contains(enteredKeyword.toLowerCase());
      }).isNotEmpty?productsListFilter
          .where((user) {
        return
          user.name.toLowerCase().contains(enteredKeyword.toLowerCase());
      })
          .toList():productsListFilter
          .where((user) {
        return
          user.code.toString().toLowerCase().contains(enteredKeyword.toLowerCase());
      })
          .toList();
    }
    if(results.isEmpty){
      productsListFilter=await _databaseHelper.retrieveAllProductsFromDb('SELECT DISTINCT *'
          ' FROM sma_products '
          ' WHERE  name LIKE "%$enteredKeyword%" OR code LIKE "%$enteredKeyword%"'
          ' AND hide_pos = 0'
          ' AND warehouse = "${appDataController.appData.warehouseId}"'
      );
      results=productsListFilter;
    }
    productsListFilter = _productsList;
    productsList = results;
    notifyListeners();
  }
  void categoriesFilter(String enteredKeyword) {
    List<Categories> results = [];
    if (enteredKeyword.isEmpty) {
      results = _categoriesList;
    } else {
      results = _categoriesList.where((item) => item.name.toString().toLowerCase().
      contains(enteredKeyword.toString().toLowerCase())).toList();
    }
    categoriesList = results;
    notifyListeners();
  }

  restFilter(AppDataController appDataController){
    if(filterController.text!=""){
      productsFilter('',appDataController);
      filterController.text='';
    }
    notifyListeners();
  }

  restListProducts(){
    _productsList.length = 0;
    productsList.length = 0;
    productsListFilter.length = 0;
    loadingP = true;
    offsetP = 0;
    notifyListeners();
  }
  restListPromo(){
    promoList.length = 0;
    _promoList.length = 0;
    promoListFilter.length = 0;
    loadingPromo = true;
    offsetPromo = 0;
    notifyListeners();
  }

}