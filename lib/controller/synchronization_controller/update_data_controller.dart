import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/services/remoteData/remote_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/database/database_model/api_keys.dart';
import '../../model/database/database_model/companies.dart';
import '../../model/database/database_model/get_data_request.dart';
import '../../model/database/database_model/response_post_data.dart';


class UpdateDataController {
  final DatabaseHelper _databaseHelper= DatabaseHelper();
  String? apiKey,warehouseCode,userId;
  int? total=0;
  List<Companies>? companies;
  List<Companies>? biller;
  Future<void> setDataPostApi({required AppDataController appDataController}) async {
    List<ApiKeys> apiKeysList = await _databaseHelper.retrieveApiKeysFromDb('SELECT * FROM sma_api_keys');
    apiKey = apiKeysList.isNotEmpty?apiKeysList.last.key.toString().trim():appDataController.appData.apiKey;
    warehouseCode = apiKeysList.isNotEmpty?apiKeysList.last.reference.toString().trim():appDataController.appData.warehouseCode;
    userId=appDataController.appData.userId;
  }

  Future<int> getUpdateProductPricesFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.pricing,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetDataRequest getDataRequest=GetDataRequest.fromJson(value.data);
            if(getDataRequest.product_prices!=null){await _databaseHelper.insertTableDB("sma_product_prices",getDataRequest.product_prices);}
            if(getDataRequest.price_groups!=null){await _databaseHelper.insertTableDB("sma_price_groups",getDataRequest.price_groups);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Price Groups');
        ToastWidget.getToast('$e in Price Groups');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateGlPaymentMethodsFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.paymentsType,
          query: {
            "api-key": apiKey,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetDataRequest getDataRequest=GetDataRequest.fromJson(value.data);
            if(getDataRequest.gl_payment_methods!=null){await _databaseHelper.insertTableDB("sma_gl_payment_methods",getDataRequest.gl_payment_methods);}
            if(getDataRequest.payment_type!=null){await _databaseHelper.insertTableDB("sma_payment_type",getDataRequest.payment_type);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Payment Type');
        ToastWidget.getToast('$e in Payment Type');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateSettingsFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        SharedPreferences preferences = await SharedPreferences.getInstance();
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.settings,
          query: {
            "api-key": apiKey,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetDataRequest getDataRequest=GetDataRequest.fromJson(value.data);
            if(getDataRequest.possettings !=null){await _databaseHelper.insertTableDB("sma_pos_settings",getDataRequest.possettings);}
            if(getDataRequest.settings!=null){await _databaseHelper.insertTableDB("sma_settings",getDataRequest.settings);}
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
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Settings');
        ToastWidget.getToast('$e in Settings');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateUsersFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.users,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
            "user_id":userId
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetUsers getUsers=GetUsers.fromJson(value.data);
            if(getUsers.users!=null){await _databaseHelper.insertTableDB("sma_users",getUsers.users);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Users');
        ToastWidget.getToast('$e in Users');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateUnitsFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.units,
          query: {
            "api-key": apiKey,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetUnits getUnits=GetUnits.fromJson(value.data);
            if(getUnits.units!=null){await _databaseHelper.insertTableDB("sma_units",getUnits.units);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Units');
        ToastWidget.getToast('$e in Units');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdatePromoFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.promos,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetPromo getPromo=GetPromo.fromJson(value.data);
            if(getPromo.promo!=null){await _databaseHelper.insertTableDB("sma_promo",getPromo.promo);}
            if(getPromo.promo_details!=null){await _databaseHelper.insertTableDB("sma_promo_details",getPromo.promo_details);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Promo Details');
        ToastWidget.getToast('$e in Promo Details');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateWarehousesFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.warehouse,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetWarehouses getWarehouses=GetWarehouses.fromJson(value.data);
            if(getWarehouses.warehouses!=null){await _databaseHelper.insertTableDB("sma_warehouses",getWarehouses.warehouses);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Warehouses');
        ToastWidget.getToast('$e in Warehouses');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateProductVariantsFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.variants,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetDataRequest getDataRequest=GetDataRequest.fromJson(value.data);
            if(getDataRequest.product_variants!=null){await _databaseHelper.insertTableDB("sma_product_variants",getDataRequest.product_variants);}
            if(getDataRequest.variants!=null){await _databaseHelper.insertTableDB("sma_variants",getDataRequest.variants);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Variants');
        ToastWidget.getToast('$e in Variants');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateExpenseCategoriesFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.expenseCategories,
          query: {
            "api-key": apiKey,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetExpenseCategories getExpenseCategories=GetExpenseCategories.fromJson(value.data);
            if(getExpenseCategories.expenseCategories!=null){await _databaseHelper.insertTableDB("sma_expense_categories",getExpenseCategories.expenseCategories);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Expense Categories');
        ToastWidget.getToast('$e in Expense Categories');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }

  Future<int> getUpdateDeptFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.resturant,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetDataRequest getDataRequest=GetDataRequest.fromJson(value.data);
            if(getDataRequest.resturant_tables!=null){await _databaseHelper.insertTableDB("sma_resturant_tables",getDataRequest.resturant_tables);}
            if(getDataRequest.dept!=null){await _databaseHelper.insertTableDB("sma_dept",getDataRequest.dept);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Resturant Tables');
        ToastWidget.getToast('$e in Resturant Tables');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateCustomerGroupsFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.customerGroups,
          query: {
            "api-key": apiKey,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetCustomerGroups getCustomerGroups=GetCustomerGroups.fromJson(value.data);
            if(getCustomerGroups.customerGroups!=null){await _databaseHelper.insertTableDB("sma_customer_groups",getCustomerGroups.customerGroups);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Customer Groups');
        ToastWidget.getToast('$e in Customer Groups');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateCurrenciesFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.currencies,
          query: {
            "api-key": apiKey,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetCurrencies currencies = GetCurrencies.fromJson(value.data);
            if(currencies.currencies!=null){await _databaseHelper.insertTableDB("sma_currencies",currencies.currencies);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in currencies ');
        ToastWidget.getToast('$e in currencies ');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }

  Future<int> getUpdateCompaniesFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.customers,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetCompanies getCompanies=GetCompanies.fromJson(value.data);
            if(getCompanies.companies!=null){
              await _databaseHelper.insertTableDB("sma_companies",getCompanies.companies);
              companies=getCompanies.companies;
            }
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Companies');
        ToastWidget.getToast('$e in Companies');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateCouponsFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.getCoupons,
          query: {
            "api-key": apiKey,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetCoupons getCoupons=GetCoupons.fromJson(value.data);
            if(getCoupons.coupons!=null){
              print("${getCoupons.coupons!.length} getCoupons.coupons");
              await _databaseHelper.insertTableDB("sma_coupons",getCoupons.coupons);
              for(var item in getCoupons.coupons!){
                if(item.couponsProducts!=null){
                  for(var products in item.couponsProducts!){
                    List couponsList=await _databaseHelper.retrieveAnySELECTItemFromDb('SELECT id FROM sma_coupons_products where product_code="${products.productCode}" and coupon_id="${products.couponId}" ');
                    if(couponsList.isEmpty){
                      await _databaseHelper.insertToTableDB("sma_coupons_products", products.toMap());
                    }
                  }
                }
                if(item.couponsCategories!=null){
                  print("${item.couponsCategories!.length} couponsCategories");
                  for(var categories in item.couponsCategories!){
                    List couponsList=await _databaseHelper.retrieveAnySELECTItemFromDb('SELECT id FROM sma_coupons_categories where category_id="${categories.categoryId}" and coupon_id="${categories.couponId}" ');
                    if(couponsList.isEmpty){
                      await _databaseHelper.insertToTableDB("sma_coupons_categories", categories.toMap());
                    }
                  }
                }
                if(item.couponsCode!=null){
                  print("${item.couponsCode!.length} couponsCode");
                  for(var couponsCode in item.couponsCode!){
                    List couponsList=await _databaseHelper.retrieveAnySELECTItemFromDb('SELECT id FROM sma_coupons_code where coupon_code="${couponsCode.couponCode}" and coupon_id="${couponsCode.couponId}" ');
                    if(couponsList.isEmpty){
                      await _databaseHelper.insertToTableDB("sma_coupons_code", couponsCode.toMap());
                    }
                  }
                }
              }
            }
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Coupons');
        ToastWidget.getToast('$e in Coupons');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<int> getUpdateBillersFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.billers,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetCompanies getCompanies=GetCompanies.fromJson(value.data);
            if(getCompanies.companies!=null){
              await _databaseHelper.insertTableDB("sma_companies",getCompanies.companies);
              biller=getCompanies.companies;
            }
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Billers');
        ToastWidget.getToast('$e in Billers');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }
  Future<void> getAllProductsRequest({
    required AppDataController appDataController,
    required bool allProducts,
  })async{
    try {
      await getDataProductsRequest(start: "1",getTotal: true,allProducts:allProducts?true:appDataController.syncAllProduct!);
      int start=1;
      int getTime=(total! ~/500)+1;
      print("$getTime getTime");
      for(int i=0;i<getTime;i++){
        await getDataProductsRequest(start: start.toString(),getTotal:false,allProducts:allProducts?true:appDataController.syncAllProduct!);
        start=500*(i+1);
      }
    }catch(e){
      print('$e in Products');
      ToastWidget.getToast('$e in Products');
    }
  }
  Future<int> getDataProductsRequest({
    required String start,
    required bool getTotal,
    required bool allProducts,
  }) async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.products,
          query:allProducts?{
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
            "limit": getTotal?"1":"500",
            "start": start,
          }:{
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
              print("$total total");
            }else{
              GetDataProducts getDataProducts = GetDataProducts.fromJson(value.data);
              if(getDataProducts.getProducts!.products !=null){await _databaseHelper.insertTableDB("sma_products",getDataProducts.getProducts!.products);}
            }
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType = 2;
        print('$e in Products');
        ToastWidget.getToast('$e in Products');
      }}
    else {
      responseType=3;
    }
    return responseType;
  }

  Future<int> getDataWarehousesProductsRequest({
    required String apiKey,
    required String warehouseCode,
    required String userId,
  }) async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.wProducts,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
            'user_id': userId,
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetDataWarehousesProducts getDataWarehousesProducts = GetDataWarehousesProducts
                .fromJson(value.data);
            if (getDataWarehousesProducts.getWarehousesProducts!
                .warehousesProducts != null) {
              await _databaseHelper.insertTableDB("sma_warehouses_products",
                  getDataWarehousesProducts.getWarehousesProducts!
                      .warehousesProducts);
            }
          } else {
            responseType = 2;
          }
        }
        );
      } catch (e) {
        responseType = 2;
        print("$e in Warehouses Products");
        ToastWidget.getToast('$e in Warehouses Products');
      }
    }
    else {
      responseType = 3;
    }
    return responseType;
  }
  Future<int> getUpdateCategoriesFromApi() async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().getDataRequest(
          endPoint: ApiConstantsV2.categories,
          query: {
            "api-key": apiKey,
            "warehouse_code": warehouseCode,
            "cat_type":"all"
          },
        ).then((value) async {
          if (value.statusCode == 200) {
            GetCategories getCategories=GetCategories.fromJson(value.data);
            if(getCategories.categories!=null){await _databaseHelper.insertTableDB("sma_categories",getCategories.categories);}
          }else{
            responseType=2;
          }
        }
        );
      }catch(e){
        responseType=2;
        print('$e in Categories');
        ToastWidget.getToast('$e in Categories');
      }
    }
    else {
      responseType=3;
    }
    return responseType;
  }

  Future<void> postCustomerToApiIFNotFound() async {
    try {
      List<Companies> newData = companies!;
      List<Companies> oldData = [];
      int limit = 1;
      int state = 1;
      for (int i = 0; i < state; i++) {
        List<Companies> oldsData = await _databaseHelper
            .retrieveCompaniesFromDb(
            'SELECT * FROM sma_companies LIMIT 500 OFFSET $limit');
        limit = limit + 500;
        if (oldsData.isEmpty) {
          break;
        } else {
          state++;
        }
        for (int s = 0; s < oldsData.length; s++) {
          oldData.add(oldsData[s]);
        }
      }
      for (var item in biller!) {
        List<Companies> results = newData
            .where((user) =>
            user.id.toString().toLowerCase().contains(
                item.id.toString().toLowerCase())).isNotEmpty ? newData
            .where((user) {
          return
            user.name!.toString().toLowerCase().contains(
                item.name.toString().toLowerCase());
        }).toList() : newData
            .where((user) {
          return
            user.company!.toString().toLowerCase().contains(
                item.company.toString().toLowerCase());
        }).toList();
        if (results.isEmpty) {
          newData.add(item);
        }
      }
      print(newData.length);
      print(oldData.length);
      List<Companies> postData = [];
      for (var item in oldData) {
        List<Companies> results = newData
            .where((user) =>
            user.id.toString().toLowerCase().contains(
                item.id.toString().toLowerCase())).isNotEmpty ? newData
            .where((user) {
          return
            user.name!.toString().toLowerCase().contains(
                item.name.toString().toLowerCase());
        }).toList() : newData
            .where((user) {
          return
            user.company!.toString().toLowerCase().contains(
                item.company.toString().toLowerCase());
        }).toList();
        if (results.isEmpty) {
          if (item.api.toString() == "1") {
            postData.add(item);
            print("${item.customer_group_id} items.company deleted");
          }
        }
      }
      print("${postData.length} postData.postData");
      RCustomer rCustomer = RCustomer();
      if (postData.isNotEmpty) {
        PostApiController postApiController = PostApiController();
        rCustomer = await postApiController.postCustomerToApi(
            customerList: postData,
            apiKey: apiKey!,
            warehouseCode: warehouseCode!);
      }
      if (rCustomer.responseCustomer != null) {
        for (var item in rCustomer.responseCustomer!) {
          if (item.status) {
            List<Companies> results = postData.where((user) =>
                user.id!.toString().toLowerCase().contains(
                    item.offlineId.toString().toLowerCase())).toList();
            if (results.isNotEmpty) {
              results.first.api = 1;
              companies!.add(results.first);
            }
          }
        }
      }
    } catch (e) {
      print("$e catch");
    }
  }
  Future<void> compareCompaniesData() async {
    try{
    List<Companies> newData = companies!;
    List<Companies> oldData = [];
    int limit=1;
    int state=1;
    for(int i=0;i<state;i++){
      List<Companies> oldsData = await _databaseHelper.retrieveCompaniesFromDb('SELECT * FROM sma_companies LIMIT 500 OFFSET $limit');
      limit=limit+500;
      if(oldsData.isEmpty){
        break;
      }else{
        state++;
      }
      for(int s=0;s<oldsData.length;s++){
        oldData.add(oldsData[s]);
      }
    }
    print("${oldData.length} oldData");
    print("${newData.length} newData");
    List<Companies> updatedData = [];
    List<Companies> deleteData = [];
    for (var items in oldData) {
      List<Companies> results = newData.where((user) =>
          user.id.toString().toLowerCase().contains(items.id.toString().toLowerCase())).toList();
      if (results.isEmpty) {
        if(items.api.toString()!="0"){
          print("${items.company} ${items.api} isEmptycompany");
          deleteData.add(items);
        }else{
          print("${items.company} ${items.id} isEmptycompany asaa");
          print("${newData.length} ${items.id} isEmptycompany asaa");
          for (var itemsCus in newData) {
            if(itemsCus.company.toString().trim()==items.company.toString().trim()){
              print("${items.company} ${items.id} isEmptycompany asaa");
              print("${itemsCus.company} ${itemsCus.id} isEmptycompany asaasss");
              deleteData.add(items);
            }
          }
        }
      }
    }

    for (var item in newData) {
      updatedData.add(item);
    }
    await _databaseHelper.deleteTableDataAll("sma_companies",deleteData);
    await _databaseHelper.insertTableDB("sma_companies",updatedData);
  } catch (e) {
  print("$e catch");
  }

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



  Future<int> updateSynchronizationData(AppDataController appDataController,BuildContext context,{bool allProducts=false})async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        print("start updateSynchronizationData");
        await setDataPostApi(appDataController: appDataController);
        await getUpdateCategoriesFromApi();
        await getDataWarehousesProductsRequest(apiKey: apiKey!,warehouseCode: warehouseCode!,userId: userId!);
        await getAllProductsRequest(appDataController: appDataController,allProducts:allProducts);
        await getUpdateBillersFromApi();
        await getUpdateCompaniesFromApi();
        await getUpdateCustomerGroupsFromApi();
        await getUpdateDeptFromApi();
        await getUpdateExpenseCategoriesFromApi();
        await getUpdateProductVariantsFromApi();
        await getUpdateCouponsFromApi();
        await getUpdateWarehousesFromApi();
        await getUpdatePromoFromApi();
        await getUpdateUnitsFromApi();
        await getUpdateUsersFromApi();
        await getUpdateSettingsFromApi();
        await getUpdateGlPaymentMethodsFromApi();
        await getUpdateProductPricesFromApi();
        await postCustomerToApiIFNotFound();
        await compareCompaniesData();
        await getUpdateCurrenciesFromApi();
        await getModifiersRequest();
        print("end updateSynchronizationData");
      } catch (e) {
        responseType = 2;
        ToastWidget.getToastModel(e.toString(), context);
        print("$e catch");
      }
    } else {
      responseType = 3;
    }
    print("$responseType responseType");
    return responseType;
  }

}