// ignore_for_file: avoid_print
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/services/remoteData/remote_data_source.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/database/database_model/api_keys.dart';
import '../../model/database/database_model/get_data_request.dart';
import '../../model/database/database_model/products.dart';
import '../../model/database/database_model/response_authorize.dart';


class DatabaseSyncController with ChangeNotifier {
  final DatabaseHelper _databaseHelper= DatabaseHelper();
  TextEditingController warehouseCodeController = TextEditingController();
  String loading=LocaleKeys.loading_data.tr();
  String? apiKey,warehouseCode,userId;
  var companyController = TextEditingController();
  var userNameController = TextEditingController();
  var passwordController = TextEditingController();
  double downloadProgress = 0.0;
  int? total=0;
  int warehouseType=1;
  bool done=false;
  Timer? _timer;

  void getDownloadProgress() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (timer) {
      _getDownloadProgress;
    });
  }
  void _getDownloadProgress() {
    if (downloadProgress<90) {
      downloadProgress=downloadProgress+1;
    }
    notifyListeners();
  }
  void stopTimer() {
    _timer?.cancel();
    notifyListeners();
  }
  Future<int> postAuthorizeRequest({
    required String company,
    required String user,
    required String password,
    required AppDataController appDataController,
  }) async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        loading = LocaleKeys.loading_data.tr();
        downloadProgress = 0.0;
        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.setAuthorize,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              'Accept-Version': 'v2',
              'Accept-Language': 'en',
            },
            data: jsonEncode({
              "company": company,
              "user": user,
              "password": password})
        ).then((value) async {
          print("${value.statusCode} value.statusCode");
          if (value.statusCode == 200) {
            RAuthorize rAuthorize = RAuthorize.fromMap(value.data);
            if (rAuthorize.status) {
              if (rAuthorize.groupId.toString() == "5"||rAuthorize.groupId.toString() == "9"||rAuthorize.groupId.toString() == "1") {
                await getDataAdvanceRequest(apiKey: rAuthorize.apiKey, warehouseCode: rAuthorize.warehouseCode);
                stopTimer();
                await getAllProductsRequest();
                await getDataWarehousesProductsRequest();
                await getModifiersRequest();
                await getDataComboItemsRequest();
                appDataController.setApiKey(rAuthorize.apiKey, rAuthorize.warehouseCode);
                appDataController.setTimerSyncDuration(DateTime.now().toString());
                stopTimer();
              } else {
                responseType = 4;
              }
            } else {
              responseType = 2;
            }
          }
          else {
            responseType = 2;
          }
          print("$responseType >c responseType");
        });
      }on DioError catch (e) {
        print("${e.response!.statusCode} response!.statusCode");
        if (e.response != null) {
          if (e.response!.statusCode == 400) {
            print(LocaleKeys.invalid_warehouse_code.tr());
            responseType = 2;
          }else if (e.response!.statusCode == 403) {
            print(LocaleKeys.invalid_api_key.tr());
            responseType = 6;
          }else{
            responseType = 2;
          }
        }else{
          responseType = 2;
        }
      } catch (e) {
        responseType = 2;
        print("$e postAuthorizeRequest");
        throw Exception('${e.toString()}');
      }
    } else {
      responseType = 3;
    }
    notifyListeners();
    print("$responseType responseType");
    return responseType;
  }
  Future<int> getDataAdvanceRequest({
    required String apiKey,
    required String warehouseCode,
  }) async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        getDownloadProgress();
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.path,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
          onReceiveProgress: showDownloadProgress
        ).then((value) async {
          if (value.statusCode == 200) {
            await deleteTables();
            this.apiKey = apiKey.toString().trim();
            this.warehouseCode = warehouseCode.toString().trim();
            GetDataRequest getDataRequest = GetDataRequest.fromJson(value.data);
            await insertAllDataToDb(getDataRequest);
            downloadProgress = 100;
          } else {
            responseType = 2;
          }
          print("response>c");
        });

      }on DioError catch (e) {
        print(e);
        if (e.response != null) {
          if (e.response!.statusCode == 400) {
            print(LocaleKeys.invalid_warehouse_code.tr());
            responseType = 2;
          }else if (e.response!.statusCode == 403) {
            print(LocaleKeys.invalid_api_key.tr());
            responseType = 2;
          }else{
            responseType = 2;
          }
        }
      } catch(e){
        responseType = 2;
        throw Exception('${e.toString()}');
      }
    } else {
      responseType=3;
    }
    notifyListeners();
    return responseType;
  }
  Future<void> getAllProductsRequest()async{
    try {
      loading=LocaleKeys.loading_pro.tr();
      await getDataProductsRequest(start: "1",getTime: 1,getTotal: true);
      int start=1;
      int getTime=(total! ~/500)+1;
      print("$getTime getTime");
      for(int i=0;i<getTime;i++){
        await getDataProductsRequest(start: start.toString(),getTime: getTime,getTotal:false);
        start=500*(i+1);
        notifyListeners();
      }
      downloadProgress=100.0;
      notifyListeners();
    }catch(e){
      print("$e");
    }
  }
  Future<int> getDataProductsRequest({
    required String start,
    required bool getTotal,
    required int getTime,
  }) async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.products,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
            "limit": getTotal?"1":"500",
            "start": start,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            if(getTotal){
              GetDataProducts getDataProducts = GetDataProducts.fromJson(value.data);
              total=getDataProducts.getProducts!.total;
              downloadProgress = 0.0;
            }else{
              GetDataProducts getDataProducts = GetDataProducts.fromJson(value.data);
              await insertProductsDataToDb(getDataProducts);
              downloadProgress += 100 / (getTime>100?100:getTime) ;
            }
          }else{
            responseType=2;
          }
          print("response>c");
        }
        );
      }catch(e){
        responseType = 2;
        print("$e");
      }}
    else {
      responseType=3;
    }
    notifyListeners();
    return responseType;
  }
  Future<int> getDataWarehousesProductsRequest() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        loading=LocaleKeys.loading_whe.tr();
        downloadProgress=0.0;
        getDownloadProgress();
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.wProducts,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
            onReceiveProgress: showDownloadProgress
        ).then((value) async {
          if (value.statusCode == 200) {
              GetDataWarehousesProducts getDataWarehousesProducts = GetDataWarehousesProducts.fromJson(value.data);
              await insertWarehousesProductsDataToDb(getDataWarehousesProducts);
              downloadProgress = 100.0;
          }else{
            responseType=2;
          }
          print("response>c");
        }
        );
      }catch(e){
        throw Exception('${e.toString()}');
      }}
    else {
      responseType=3;
    }
    notifyListeners();
    return responseType;
  }

  Future<int> postNewProductToApi() async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<Products> productsList = await _databaseHelper
            .retrieveAllProductsFromDb(
            'SELECT code FROM sma_products');
        var productsMap = productsList.map((dynamic) => {
          "code": dynamic.code
        }).toList();
        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.clearanceProducts,
            headers: {
              "Content-Type": "application/json",
              "api-key": apiKey,
              "warehouse_code": warehouseCode
            },
            data: jsonEncode({
              "user_id": userId,
              "products":[productsMap]
            })
        ).then((value) async {
          print("response>c");
        });
      } catch (e) {
        throw Exception('${e.toString()}');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<void> getAllSalesRequest({
    required AppDataController appDataController,
    String? inputWarehouseCode,
    bool compareSales=false,
  })async{
    try {
      restData();
      List<ApiKeys> apiKeysList = await _databaseHelper.retrieveApiKeysFromDb('SELECT * FROM sma_api_keys');
      apiKey = apiKeysList.isNotEmpty?apiKeysList.last.key.toString().trim():appDataController.appData.apiKey;
      warehouseCode = inputWarehouseCode ?? (apiKeysList.isNotEmpty?apiKeysList.last.reference.toString().trim():appDataController.appData.warehouseCode);
      userId=appDataController.appData.userId;
      loading=LocaleKeys.loading_sales.tr();
      await getDataSalesRequest(start: "1",getTime: 1,getTotal: true,inputWarehouseCode:inputWarehouseCode,compareSales:compareSales);
      int start=1;
      int getTime=(total! ~/500)+1;
      print("$getTime getTime");
      for(int i=0;i<getTime;i++){
        await getDataSalesRequest(start: start.toString(),getTime: getTime,getTotal:false,inputWarehouseCode:inputWarehouseCode,compareSales:compareSales);
        start=500*(i+1);
        notifyListeners();
      }
      downloadProgress=100.0;
      done=true;
      notifyListeners();
    }catch(e){
      throw Exception('${e.toString()}');
    }
  }
  Future<int> getDataSalesRequest({
    required String start,
    required bool getTotal,
    required int getTime,
    required bool compareSales,
    String? inputWarehouseCode
  }) async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.getAllSalesDetails,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
            "user_id": userId,
            "limit":getTotal?"1":"500",
            "start":start,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            if(getTotal){
              GetDataSales getDataSales = GetDataSales.fromJson(value.data);
              total=getDataSales.getSales!.total;
            }else{
              GetDataSales getDataSales = GetDataSales.fromJson(value.data);
              if(compareSales){
                compareSalesDataToDb(getDataSales);
              }else{
                insertSalesDataToDb(getDataSales,inputWarehouseCode:inputWarehouseCode);
              }
              downloadProgress += 100 / (getTime>100?100:getTime) ;
            }
          }else{
            responseType=2;
          }
          print("response>c");
        }
        );
      }catch(e){
        throw Exception('${e.toString()}');
      }}
    else {
      responseType=3;
    }
    notifyListeners();
    return responseType;
  }
  Future<int> postProductRequest({
    required String userId,
    required String key,
    required String warehouseCode,
  }) async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<Products> productsList = await _databaseHelper.retrieveAllProductsFromDb("SELECT code FROM sma_products");
        if(productsList.isNotEmpty){
        var productsMap = productsList.map((dynamic) =>
        {
          "code": dynamic.code
        }).toList();

        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.clearanceProducts,
            headers: {
              "Content-Type": "application/json",
              "api-key": key,
              "warehouse_code": warehouseCode,
              "Accept-Version": "V2",
              "Accept-Language": "en-US,en;q=0.5"
            },
            data:jsonEncode({
              "user_id": userId,
              "products": productsMap
            })
        ).then((value) async {
          if (value.statusCode == 200) {
          } else {
            responseType = 2;
          }
          print("response>c");
        });}
      }catch(e){
        throw Exception('${e.toString()}');
      }
    } else {
      responseType=3;
    }
    notifyListeners();
    return responseType;
  }
  void showDownloadProgress(received, total) {
    if (downloadProgress <= 95) {
      downloadProgress=(received / 5880689 * 100);
      notifyListeners();
    }
  }

  Future<int> getDataComboItemsRequest() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        loading=LocaleKeys.loading_whe.tr();
        downloadProgress=0.0;
        getDownloadProgress();
        await RemoteDataSource().getDataRequest(
            endPoint: ApiConstantsV2.comboItems,
            query: {
              "api-key": apiKey,
              "warehouse_code": warehouseCode,
            },
            onReceiveProgress: showDownloadProgress
        ).then((value) async {
          if (value.statusCode == 200) {
            GetComboItems getComboItems = GetComboItems.fromJson(value.data);
            await insertComboItemsDataToDb(getComboItems);
            downloadProgress = 100.0;
          }else{
            responseType=2;
          }
          print("response>c");
        }
        );
      }catch(e){
        print("$e getDataComboItemsRequest");
      }}
    else {
      responseType=3;
    }
    notifyListeners();
    return responseType;
  }

  Future<int> getModifiersRequest() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.modifiers,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetModifiers getModifiers = GetModifiers.fromJson(value.data);
            await insertModifierDataToDb(getModifiers);
          }else{
            responseType=2;
          }
          print("response>c");
        }
        );
      }catch(e){
        print("$e getModifiersRequest");
      }}
    else {
      responseType=3;
    }
    notifyListeners();
    return responseType;
  }
  insertModifierDataToDb(GetModifiers getModifiers)async{
    if(getModifiers.modifier !=null){
      await _databaseHelper.insertTableDB("sma_modifiers",getModifiers.modifier);
    }
    if(getModifiers.categoryModifier !=null){
      await _databaseHelper.insertTableDB("sma_category_modifiers",getModifiers.categoryModifier);
    }
  }
  insertComboItemsDataToDb(GetComboItems getComboItems)async{
    if(getComboItems.comboItem !=null){
      await _databaseHelper.insertTableDB("sma_combos_items",getComboItems.comboItem);
    }
  }

  deleteTables()async{
    List tables=[];
    if(Platform.isAndroid){
      await _databaseHelper.createDatabaseBackup();
    }
    tables.add("sma_variants");
    tables.add("sma_product_variants");
    tables.add("sma_resturant_tables");
    tables.add("sma_dept");
    tables.add("sma_resturant_emp");
    tables.add("sma_resturant_emp_types");
    tables.add("sma_product_prices");
    tables.add("sma_price_groups");
    tables.add("sma_warehouses_products");
    tables.add("sma_warehouses");
    tables.add("sma_expense_categories");
    tables.add("sma_payment_type");
    tables.add("sma_promo_details");
    tables.add("sma_promo");
    tables.add("sma_customer_groups");
    tables.add("sma_permissions");
    tables.add("sma_gl_payment_methods");
    tables.add("sma_units");
    tables.add("sma_pos_settings");
    tables.add("sma_settings");
    tables.add("sma_companies");
    tables.add("sma_users");
    tables.add("sma_products");
    tables.add("sma_categories");
    tables.add("sma_tax_rates");
    tables.add("sma_printers");
    tables.add("pos_printing_stream_products");
    tables.add("pos_printing_stream_categories");
    tables.add("pos_printing_stream");
    tables.add("sma_sales");
    tables.add("sma_connect_cashier");
    tables.add("sma_payments");
    tables.add("sma_sale_items");
    tables.add("sma_pos_register");
    tables.add("sma_api_keys");
    tables.add("sma_expenses");
    tables.add("sma_data_app_use");
    tables.add("sma_coupons");
    tables.add("sma_catch_receipt");
    tables.add("sma_coupons_categories");
    tables.add("sma_coupons_code");
    tables.add("sma_coupons_products");
    tables.add("sma_modifiers");
    tables.add("sma_category_modifiers");
    tables.add("sma_combos_items");
    tables.add("sma_sale_item_modifiers");
    for(int i=0;i<tables.length;i++){
      await _databaseHelper.deleteTableDataDb(tables[i]);
      await _databaseHelper.deleteTableDataSequenceDb(tables[i]);
    }
    return true;
  }


  insertAllDataToDb(GetDataRequest getDataRequest)async{
    try{
    SharedPreferences preferences = await SharedPreferences.getInstance();
    if(getDataRequest.categories!=null){await _databaseHelper.insertTableDB("sma_categories",getDataRequest.categories);}
    if(getDataRequest.resturant_tables!=null){await _databaseHelper.insertTableDB("sma_resturant_tables",getDataRequest.resturant_tables);}
    if(getDataRequest.dept!=null){await _databaseHelper.insertTableDB("sma_dept",getDataRequest.dept);}
    if(getDataRequest.variants!=null){await _databaseHelper.insertTableDB("sma_variants",getDataRequest.variants);}
    if(getDataRequest.resturant_emp!=null){await _databaseHelper.insertTableDB("sma_resturant_emp",getDataRequest.resturant_emp);}
    if(getDataRequest.resturant_emp_types!=null){await _databaseHelper.insertTableDB("sma_resturant_emp_types",getDataRequest.resturant_emp_types);}
    if(getDataRequest.product_prices!=null){await _databaseHelper.insertTableDB("sma_product_prices",getDataRequest.product_prices);}
    if(getDataRequest.price_groups!=null){await _databaseHelper.insertTableDB("sma_price_groups",getDataRequest.price_groups);}
    if(getDataRequest.warehouses!=null){await _databaseHelper.insertTableDB("sma_warehouses",getDataRequest.warehouses);}
    if(getDataRequest.currencies!=null){await _databaseHelper.insertTableDB("sma_currencies",getDataRequest.currencies);}
    if(getDataRequest.expense_categories!=null){await _databaseHelper.insertTableDB("sma_expense_categories",getDataRequest.expense_categories);}
    if(getDataRequest.promo!=null){await _databaseHelper.insertTableDB("sma_promo",getDataRequest.promo);}
    if(getDataRequest.giftcards!=null){await _databaseHelper.insertTableDB("sma_gift_cards",getDataRequest.giftcards);}
    if(getDataRequest.payment_type!=null){await _databaseHelper.insertTableDB("sma_payment_type",getDataRequest.payment_type);}
    if(getDataRequest.customer_groups!=null){await _databaseHelper.insertTableDB("sma_customer_groups",getDataRequest.customer_groups);}
    if(getDataRequest.units!=null){await _databaseHelper.insertTableDB("sma_units",getDataRequest.units);}
    if(getDataRequest.gl_payment_methods!=null){await _databaseHelper.insertTableDB("sma_gl_payment_methods",getDataRequest.gl_payment_methods);}
    if(getDataRequest.possettings !=null){await _databaseHelper.insertTableDB("sma_pos_settings",getDataRequest.possettings);}
    if(getDataRequest.settings!=null){await _databaseHelper.insertTableDB("sma_settings",getDataRequest.settings);}
    if(getDataRequest.companies!=null){await _databaseHelper.insertTableDB("sma_companies",getDataRequest.companies);}
    if(getDataRequest.users!=null){await _databaseHelper.insertTableDB("sma_users",getDataRequest.users);}
    if(getDataRequest.taxrates!=null){await _databaseHelper.insertTableDB("sma_tax_rates",getDataRequest.taxrates);}
    await insertProductsDetailsToDb(getDataRequest);
    if (getDataRequest.settings!=null) {
      if (getDataRequest.settings!.first.effectiveEndDate!=null &&getDataRequest.settings!.first.effectiveEndDate!=""){
        preferences.setString("effectiveEndDate", getDataRequest.settings!.first.effectiveEndDate.toString());
      }
      if (getDataRequest.settings!.first.sunmi_version!=null &&getDataRequest.settings!.first.sunmi_version!=""){
        preferences.setString("sunmi_version", getDataRequest.settings!.first.sunmi_version.toString());
      }
      if (getDataRequest.settings!.first.IsResturant!=null &&getDataRequest.settings!.first.IsResturant!=""){
        preferences.setInt("IsResturant", int.parse(getDataRequest.settings!.first.IsResturant.toString()));
      }
      if (getDataRequest.settings!.first.active!=null &&getDataRequest.settings!.first.active!=""){
        preferences.setBool("activeCpeSystem", int.parse(getDataRequest.settings!.first.active.toString())==1?true:false);
      }
    }
    }catch(e){
      print(e);
    }
  }
  insertProductsDetailsToDb(GetDataRequest getDataRequest)async{
  try{
    if(getDataRequest.promo_details!=null){await _databaseHelper.insertTableDB("sma_promo_details",getDataRequest.promo_details);}
    if(getDataRequest.product_variants!=null){await _databaseHelper.insertTableDB("sma_product_variants",getDataRequest.product_variants);}
  }catch(e){
    print(e);
  }
  }
  insertProductsDataToDb(GetDataProducts getDataProducts)async{
    if(getDataProducts.getProducts!.products !=null){await _databaseHelper.insertTableDB("sma_products",getDataProducts.getProducts!.products);}
  }
  insertWarehousesProductsDataToDb(GetDataWarehousesProducts getDataWarehousesProducts)async{
    if(getDataWarehousesProducts.getWarehousesProducts!.warehousesProducts!=null){await _databaseHelper.insertTableDB("sma_warehouses_products",getDataWarehousesProducts.getWarehousesProducts!.warehousesProducts);}
  }
  insertSalesDataToDb(GetDataSales getDataSales,{String? inputWarehouseCode})async {
    if (getDataSales.getSales!.sales != null) {
      for (var item in getDataSales.getSales!.sales!) {
        List<Sales> invoiceList = await _databaseHelper.retrieveSalesFromDb(
            "SELECT id FROM sma_sales WHERE reference_no='${item.reference_no}'"
                " and date='${DateConverter.dateToDateAndTimeDef(item.date)}' and biller_id='${item.biller_id}' ");
        if (invoiceList.isEmpty) {
          item.api = 1;
          item.paid??=0.0;
          item.actual_paid = item.paid;
          item.payment_status=NumberConverter.convertPriceDoublePost(item.paid)>=NumberConverter.convertPriceDoublePost(item.grand_total)?"paid":
          0>=NumberConverter.convertPriceDoublePost(item.paid)?"pending":"partial";
          item.sale_status=item.sale_status=="returned"?item.sale_status:item.payment_status=="pending"?"pending":"completed";
          int id = await _databaseHelper.insertToTableDB("sma_sales", item.toMap(inputWarehouseCode:inputWarehouseCode));
          print("$id id");
          print("$id id");
          if (item.items != null) {
            for (var items in item.items!) {
              items.sale_id = id;
            }
            await _databaseHelper.insertTableDB("sma_sale_items", item.items);
          }
          if (item.payment != null) {
            for (var items in item.payment!) {
              items.sale_id = id;
              items.api = 1;
            }
            await _databaseHelper.insertTableDB("sma_payments", item.payment);
          }
        }else{
          item.api = 1;
          item.paid??=0.0;
          item.actual_paid = item.paid;
          item.payment_status=NumberConverter.convertPriceDoublePost(item.paid)>=NumberConverter.convertPriceDoublePost(item.grand_total)?"paid":
          0>=NumberConverter.convertPriceDoublePost(item.paid)?"pending":"partial";
          item.payment_status=item.payment_status!=invoiceList.first.payment_status?invoiceList.first.payment_status:item.payment_status;
          item.sale_status=item.sale_status=="returned"?item.sale_status:item.payment_status=="pending"?"pending":"completed";
          await _databaseHelper.updateTableData("sma_sales", item.toMapUpdate(inputWarehouseCode:inputWarehouseCode), 'reference_no = ?',[item.reference_no]);
        }
      }
    }
  }
  compareSalesDataToDb(GetDataSales getDataSales)async {
    if (getDataSales.getSales!.sales != null) {
      for (var item in getDataSales.getSales!.sales!) {
        List<Sales> invoiceList = await _databaseHelper.retrieveSalesFromDb(
            "SELECT id FROM sma_sales WHERE reference_no='${item.reference_no}'"
                " and date='${DateConverter.dateToDateAndTimeDef(item.date)}' and biller_id='${item.biller_id}' ");
        if (invoiceList.isNotEmpty){
          var updateSales={
            "api":1,
          };
          await _databaseHelper.updateTableData("sma_sales", updateSales, 'reference_no = ?',[item.reference_no]);
        }
      }
    }
  }
  setWarehouseType(int value){
    warehouseType = value;
    notifyListeners();
  }
  restSales(){
    warehouseCodeController.text="";
    warehouseType = 1;
    notifyListeners();
  }

  restData(){
    loading=LocaleKeys.loading_data.tr();
    downloadProgress = 0.0;
    total=0;
    done=false;
    notifyListeners();
  }
  restController(){
    passwordController.text="";
    userNameController.text="";
    companyController.text="";
    notifyListeners();
  }
}
