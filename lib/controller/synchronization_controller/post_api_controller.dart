import 'dart:convert';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/services/remoteData/remote_data_source.dart';
import '../../model/database/database_model/api_keys.dart';
import '../../model/database/database_model/catch_receipt.dart';
import '../../model/database/database_model/companies.dart';
import '../../model/database/database_model/expenses.dart';
import '../../model/database/database_model/payments.dart';
import '../../model/database/database_model/products.dart';
import '../../model/database/database_model/response_post_data.dart';
import '../../model/database/database_model/sale_items.dart';
import '../../model/database/database_model/sales.dart';
import '../../model/database/database_model/sma_pos_register.dart';
import 'package:flutter/material.dart';


class PostApiController with ChangeNotifier{
  final DatabaseHelper _databaseHelper= DatabaseHelper();
  String? apiKey,warehouseCode,userId;

  Future<void> setDataPostApi({required AppDataController appDataController}) async {
    List<ApiKeys> apiKeysList = await _databaseHelper.retrieveApiKeysFromDb('SELECT * FROM sma_api_keys');
    apiKey = apiKeysList.isNotEmpty?apiKeysList.last.key.toString().trim():appDataController.appData.apiKey;
    warehouseCode = apiKeysList.isNotEmpty?apiKeysList.last.reference.toString().trim():appDataController.appData.warehouseCode;
    userId=appDataController.appData.userId;
  }
  Future<int> postSalesToApi({
    required String start,
    required AppDataController appDataController,
  }) async {
    int responseType=1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<Sales> salesList=await _databaseHelper.retrieveSalesFromDb('SELECT * FROM sma_sales where api=0 ');
        print(salesList.length);
        List<Sales> allSales = [];
        if (salesList.isNotEmpty) {
          for (var item in salesList) {
            item.warehouse_code??=appDataController.appData.warehouseCode;
            item.warehouse_id??=appDataController.appData.warehouseId;
            item.app_version=appDataController.appVersion;
            item.isTobacco=appDataController.appData.isTobacco?1:0;
            List<SaleItems> invoiceItemsList = await _databaseHelper.retrieveSaleItemsFromDb('SELECT * FROM sma_sale_items WHERE sale_id = "${item.id}"');
            List<Payments> paymentsList = await _databaseHelper.retrievePaymentFromDb('SELECT * FROM sma_payments WHERE sale_id = "${item.id}"');
            allSales.add(Sales.fromPostMap(item.toPostMap(), paymentsList, invoiceItemsList));
          }
          var invoiceMap = allSales.map((dynamic) => dynamic.toPostMap()).toList();
          await RemoteDataSource().postDataRequest(
              endPoint: ApiConstantsV2.setInvoices,
              headers: {
                "Content-Type": "application/json",
                "api-key": apiKey,
                "warehouse_code": warehouseCode
              },
              data:jsonEncode({"sales": invoiceMap})
          ).then((value) async {
            if (value.statusCode == 200) {
              RSales responseSales=RSales.fromMap(value.data);
              await updateSalesStatus(responseSales.responseSales!);
            } else {
              responseType = 2;
            }
            print("response>c");
          });
        }
      } catch (e) {
        responseType = 2;
        print('$e in Post Sales');
        ToastWidget.getToast('$e in Post Sales');
      }
    } else {
      responseType=3;
    }
    return responseType;
  }
  Future<void> postAllSalesToApi({
    required AppDataController appDataController,
  })async{
    try {
      List<Sales> invoiceList=await _databaseHelper.retrieveSalesFromDb("SELECT id FROM sma_sales where api=0");
      int start=1;
      int getTime=(invoiceList.length ~/30)+1;
      print("$getTime getTime");
      for(int i=0;i<getTime;i++){
        await postSalesToApi(start: start.toString(),appDataController: appDataController);
        start=30*(i+1);
      }
    }catch(e){
      print('$e in Post All Sales');
      ToastWidget.getToast('$e in Post All Sales');
    }
  }

  Future<int> postNewProductToApi() async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<Products> productsList = await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products where api =0 ');
       if(productsList.isNotEmpty){
        var productsMap = productsList.map((dynamic) => dynamic.toPostMap())
            .toList();
        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.setProducts,
            headers: {
              "Content-Type": "application/json",
              "api-key": apiKey,
              "warehouse_code": warehouseCode
            },
            data: jsonEncode({
              "warehouse_code": warehouseCode,
              "product": productsMap
            })
        ).then((value) async {
          if (value.statusCode == 200) {
            RProducts products = RProducts.fromMap(value.data);
            await updateProductsStatus(products.responseProducts!);
          } else {
            responseType = 2;
          }
          print("response>c");
        });}
      } catch (e) {
        responseType = 2;
        print('$e in Post New Product');
        ToastWidget.getToast('$e in Post New Product');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<int> updateProductPrice() async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<Products> productsList = await _databaseHelper
            .retrieveAllProductsFromDb('SELECT * FROM sma_products where updated =0 ');
        if(productsList.isNotEmpty){
        var productsMap = productsList.map((dynamic) => dynamic.toUpdateMap())
            .toList();
        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.updatePrice,
            headers: {
              "Content-Type": "application/json",
              "api-key": apiKey,
              "warehouse_code": warehouseCode
            },
            data: jsonEncode({
              "product": productsMap
            })
        ).then((value) async {
          if (value.statusCode == 200) {
            RProducts products = RProducts.fromMap(value.data);
            await updateProductsStatus(products.responseProducts!,update: true);
          } else {
            responseType = 2;
          }
          print("response>c");
        });}
      } catch (e) {
        responseType = 2;
        print('$e in Update Product Price');
        ToastWidget.getToast('$e in Update Product Price');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<int> postNewCustomerToApi() async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<Companies> customerList = await _databaseHelper
            .retrieveCompaniesFromDb(
            'SELECT * FROM sma_companies where api=0 ');
        if(customerList.isNotEmpty){
          var customerMap = customerList.map((dynamic) => dynamic.toPostMap()).toList();
          await RemoteDataSource().postDataRequest(
              endPoint: ApiConstantsV2.setCustomer,
              headers: {
                "Content-Type": "application/json",
                "api-key": apiKey,
                "warehouse_code": warehouseCode
              },
              data: jsonEncode({
                "customer": customerMap
              })
          ).then((value) async {
            if (value.statusCode == 200) {
              RCustomer rCustomer = RCustomer.fromMap(value.data);
              await updateCustomerStatus(rCustomer.responseCustomer!);
            } else {
              responseType = 2;
            }
            print("response>c");
          });}
      } catch (e) {
        responseType = 2;
        print('$e in Post New Customer');
        ToastWidget.getToast('$e in Post New Customer');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<int> postCatchReceiptsToApi() async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<CatchReceipt> catchReceiptList = await _databaseHelper.retrieveCatchReceiptFromDb('SELECT * FROM sma_catch_receipt where api=0 ');
        if(catchReceiptList.isNotEmpty){
          var catchReceiptMap = catchReceiptList.map((dynamic) => dynamic.toPostMap()).toList();
          await RemoteDataSource().postDataRequest(
              endPoint: ApiConstantsV2.setCatchReceipts,
              headers: {
                "Content-Type": "application/json",
                "api-key": apiKey,
              },
              data: jsonEncode({
                "catch_receipts": catchReceiptMap
              })
          ).then((value) async {
            if (value.statusCode == 200) {
              RCatchReceipt rCatchReceipt = RCatchReceipt.fromMap(value.data);
              await updateCatchReceiptStatus(rCatchReceipt.responseCatchReceipt!);
            } else {
              responseType = 2;
            }
            print("response>c");
          });}
      } catch (e) {
        responseType = 2;
        print('$e in Post New Customer');
        ToastWidget.getToast('$e in Post New Customer');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<int> checkCouponFromApi({
    required String customer,
    required String customerId,
    required String couponCode,
  }) async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
          await RemoteDataSource().postDataRequest(
              endPoint: ApiConstantsV2.setCatchReceipts,
              headers: {
                "Content-Type": "application/json",
                "api-key": apiKey,
              },
              data: jsonEncode({
                "coupon_code": couponCode,
                "customer_id": customerId,
                "customer": customer
              })
          ).then((value) async {
            if (value.statusCode == 200) {
              ResponseCoupon responseCoupon = ResponseCoupon.fromMap(value.data);

            } else {
              responseType = 2;
            }
            print("response>c");
          });
      } catch (e) {
        responseType = 2;
        print('$e in Post New Customer');
        ToastWidget.getToast('$e in Post New Customer');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<RCustomer> postCustomerToApi({
    required List<Companies> customerList,
    required String apiKey,
    required String warehouseCode,
  }) async {
    RCustomer? rCustomer;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        if(customerList.isNotEmpty){
          var customerMap = customerList.map((dynamic) => dynamic.toPostMap()).toList();
          await RemoteDataSource().postDataRequest(
              endPoint: ApiConstantsV2.setCustomer,
              headers: {
                "Content-Type": "application/json",
                "api-key": apiKey,
                "warehouse_code": warehouseCode
              },
              data: jsonEncode({
                "customer": customerMap
              })
          ).then((value) async {
            if (value.statusCode == 200) {
              rCustomer = RCustomer.fromMap(value.data);
              await updateCustomerStatus(rCustomer!.responseCustomer!);
            }
            print("response>c");
          });}
      } catch (e) {
        print('$e in Post Customer');
        ToastWidget.getToast('$e in Post Customer');
      }
    }
    return rCustomer!;
  }
  Future<ResponseCoupon> postCheckCoupon({
    required String couponCode,
    required String customerId,
    required String customer,
  }) async {
    ResponseCoupon? responseCoupon;
    if (await NetworkCheckerImplement().isConnected) {
      try {
          await RemoteDataSource().postDataRequest(
              endPoint: ApiConstantsV2.preCheckCoupon,
              headers: {
                "Content-Type": "application/json",
                "api-key": apiKey,
              },
              data: jsonEncode({
                "coupon_code": couponCode,
                "customer_id": customerId,
                "customer": customer,
              })
          ).then((value) async {
            if (value.statusCode == 200) {
              responseCoupon = ResponseCoupon.fromMap(value.data);
            }
            print("response>c");
          });
      } catch (e) {
        print('$e in Post Customer');
        ToastWidget.getToast('$e in Post Customer');
      }
    }
    return responseCoupon!;
  }

  Future<int> postPosRegisterToApi() async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<SmaPosRegister> posRegisterList = await _databaseHelper
            .retrievePosRegisterFromDb(
            'SELECT * FROM sma_pos_register WHERE api=0 AND status = "close"');
        if(posRegisterList.isNotEmpty){
        var posRegisterMap = posRegisterList.map((dynamic) => dynamic.toPostMap()).toList();
        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.setPOSRegister,
            headers: {
              "Content-Type": "application/json",
              "api-key": apiKey,
              "warehouse_code": warehouseCode
            },
            data: jsonEncode({
              "pos_register": posRegisterMap
            })
        ).then((value) async {
          if (value.statusCode == 200) {
            RPosRegister register = RPosRegister.fromMap(value.data);
            await updatePosRegisterStatus(register.responsePosRegister!);
          } else {
            responseType = 2;
          }
          print("response>c");
        });}
      } catch (e) {
        responseType = 2;
        print('$e in Post Pos Register');
        ToastWidget.getToast('$e in Post Pos Register');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<int> postPaymentsToApi() async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<Payments> paymentsList = await _databaseHelper
            .retrievePaymentFromDb('SELECT * FROM sma_payments WHERE transaction_id!="null" AND api=0');
        if(paymentsList.isNotEmpty){
        var paymentsMap = paymentsList.map((dynamic) => dynamic.toPostMapPaid()).toList();
        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.setPayments,
            headers: {
              "Content-Type": "application/json",
              "api-key": apiKey,
              "warehouse_code": warehouseCode
            },
            data: jsonEncode({
              "payment": paymentsMap
            })
        ).then((value) async {
          if (value.statusCode == 200) {
            RPayment rPayment = RPayment.fromMap(value.data);
            await updatePaymentStatus(rPayment.responsePayment!);
          } else {
            responseType = 2;
          }
          print("response>c");
        });}
      } catch (e) {
        responseType = 2;
        print('$e in Post Payments');
        ToastWidget.getToast('$e in Post Payments');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<int> postExpensesToApi() async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        List<Expenses> expensesList = await _databaseHelper.retrieveExpensesFromDb('SELECT * FROM sma_expenses WHERE api=0');
        if(expensesList.isNotEmpty){
        var expensesMap = expensesList.map((dynamic) => dynamic.toPostMap()).toList();
        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.setExpenses,
            headers: {
              "Content-Type": "application/json",
              "api-key": apiKey,
              "warehouse_code": warehouseCode
            },
            data: jsonEncode({
              "payment": expensesMap
            })
        ).then((value) async {
          if (value.statusCode == 200) {
            RExpenses rExpenses = RExpenses.fromMap(value.data);
            await updateExpensesStatus(rExpenses.responseExpenses!);
          } else {
            responseType = 2;
          }
          print("response>c");
        });}
      } catch (e) {
        responseType = 2;
        print('$e in Post Expenses');
        ToastWidget.getToast('$e in Post Expenses');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<int> updateCompanies({
    required Companies companies
  }) async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.updateCustomers,
            headers: {
              "Content-Type": "application/json",
              "api-key": apiKey,
              "warehouse_code": warehouseCode
            },
            data: jsonEncode(
                companies.toPostMap()
            )
        ).then((value) async {
          if (value.statusCode == 200) {
            ResponseCustomer responseCustomer = ResponseCustomer.fromMap(value.data);
            var updateApi = {
              "updated": responseCustomer.status.toString()=="true"?1:0,
            };
            await _databaseHelper.updateTableData("sma_companies", updateApi, 'id = ?', [companies.id]);
          } else {
            responseType = 2;
          }
          print("response>c");
        });
      } catch (e) {
        responseType = 2;
        print('$e in Update Companies');
        ToastWidget.getToast('$e in Update Companies');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<void> updateAllCompanies()async{
    try {
      List<Companies> customerList = await _databaseHelper.retrieveCompaniesFromDb(
          'SELECT * FROM sma_companies where updated=0 ');
      for(var item in customerList){
        await updateCompanies(companies: item);
      }
    }catch(e){
      print('$e in Update All Companies');
      ToastWidget.getToast('$e in Update All Companies');
    }
  }
  Future<int> updateSales({
    required Sales sales
  }) async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        await RemoteDataSource().postDataRequest(
            endPoint: ApiConstantsV2.updateSales,
            headers: {
              "Content-Type": "application/json",
              "api-key": apiKey,
              "warehouse_code": warehouseCode
            },
            data: jsonEncode(
                sales.toPostUpdate()
            )
        ).then((value) async {
          if (value.statusCode == 200) {
            ResponseCustomer responseCustomer = ResponseCustomer.fromMap(value.data);
            var updateApi = {
              "updated": responseCustomer.status.toString()=="true"?1:0,
            };
            await _databaseHelper.updateTableData("sma_sales", updateApi, 'id = ?', [sales.id]);
          } else {
            responseType = 2;
          }
          print("response>c");
        });
      } catch (e) {
        responseType = 2;
        print('$e in Update Sales');
        ToastWidget.getToast('$e in Update Sales');
      }
    } else {
      responseType = 3;
    }
    return responseType;
  }
  Future<void> updateAllSales()async{
    try {
      List<Sales> salesList=await _databaseHelper.retrieveSalesFromDb('SELECT * FROM sma_sales where updated=0 ');
      for(var item in salesList){
        await updateSales(sales: item);
      }
    }catch(e){
      print('$e in Update All Sales');
      ToastWidget.getToast('$e in Update All Sales');
    }
  }
  Future<void> updateSalesStatus(List<ResponseSales> responseSales)async{
    for (var item in responseSales) {
      var updateApi = {
        "api": item.status.toString()=="true"?1:0,
      };
      print("${item.status} item.status");
      print("${item.offlinePosId} item.offlinePosId");
      await _databaseHelper.updateTableData("sma_sales", updateApi, 'id = ?', [item.offlinePosId]);
      await _databaseHelper.updateTableData("sma_payments", updateApi, 'sale_id = ?', [item.offlinePosId]);
    }
  }
  Future<void> updateProductsStatus(List<ResponseProducts> responseProducts,{bool update=false})async{
    for (var item in responseProducts) {
      var updateApi = update?{
        "updated": item.status.toString()=="true"?1:0,
      }:{
        "api": 1,
      };
      print("${item.status} item.status.");
      await _databaseHelper.updateTableData("sma_products", updateApi, 'code = ?', [item.code]);
      if(!update){await _databaseHelper.deleteTableData("sma_warehouses_products",'code = ?', [item.code]);}
    }
  }
  Future<void> updateCatchReceiptStatus(List<ResponseCatchReceipt> responseCustomer)async{
    for (var item in responseCustomer) {
      var updateApi = {
        "api": item.status.toString()=="true"?1:0,
      };
      await _databaseHelper.updateTableData("sma_catch_receipt", updateApi, 'id = ?', [item.offlineId]);
    }
  }
  Future<void> updateCustomerStatus(List<ResponseCustomer> responseCustomer)async{
    for (var item in responseCustomer) {
      var updateApi = {
        "api": item.status.toString()=="true"?1:0,
      };
      await _databaseHelper.updateTableData("sma_companies", updateApi, 'id = ?', [item.offlineId]);
    }
  }
  Future<void> updatePosRegisterStatus(List<ResponsePosRegister> responsePosRegister)async{
    for (var item in responsePosRegister) {
      var updateApi = {
        "api": item.status.toString()=="true"?1:0,
      };
      await _databaseHelper.updateTableData("sma_pos_register", updateApi, 'id = ?', [item.offlineId]);
    }
  }
  Future<void> updatePaymentStatus(List<ResponsePayment> responsePayment)async{
    for (var item in responsePayment) {
      var updateApi = {
        "api": item.status.toString()=="true"?1:0,
      };
      await _databaseHelper.updateTableData("sma_payments", updateApi, 'id = ?', [item.offlineId]);
    }
  }
  Future<void> updateExpensesStatus(List<ResponseExpenses> responseExpenses)async{
    for (var item in responseExpenses) {
      var updateApi = {
        "api": item.status.toString()=="true"?1:0,
      };
      await _databaseHelper.updateTableData("sma_expenses", updateApi, 'id = ?', [item.offlineId]);
    }
  }
  Future<int> postDataAllToApi(AppDataController appDataController)async {
    int responseType = 1;
    if (await NetworkCheckerImplement().isConnected) {
      try {
        print("start postDataAllToApi");
        await setDataPostApi(appDataController: appDataController);
        await updateProductPrice();
        await postNewProductToApi();
        await UpdateDataController().getDataWarehousesProductsRequest(apiKey: apiKey!,warehouseCode: warehouseCode!,userId: userId!);
        await updateAllCompanies();
        await postNewCustomerToApi();
        await postExpensesToApi();
        await postAllSalesToApi(appDataController: appDataController);
        await postPaymentsToApi();
        await updateAllSales();
        await postPosRegisterToApi();
        print("end postDataAllToApi");
      } catch (e) {
        responseType = 2;
        print("$e");
      }
    } else {
      responseType = 3;
    }
    print("$responseType responseType");
    return responseType;
  }

}

