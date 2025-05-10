import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:quroosh_menu/view/screen/settings_screen/printer_widget/printer_list.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';
import '../../model/database/database_helper.dart';
import '../../model/database/database_model/Printers.dart';
import '../../model/database/database_model/api_keys.dart';
import '../../model/database/database_model/app_data_model.dart';
import '../../model/database/database_model/connect_cashier.dart';
import '../../model/database/database_model/currencies.dart';
import '../../model/database/database_model/drop_down_model.dart';
import '../../model/database/database_model/payments.dart';
import '../../model/database/database_model/resturant_tables.dart';
import '../../model/t_keys.g.dart';
import '../../view/screen/settings_screen/widget/cashier_settings_widget.dart';
import '../../workmanager_callback.dart';


class AppDataController with ChangeNotifier {
  late SharedPreferences sharedPreferences;

  final DatabaseHelper _databaseHelper= DatabaseHelper();
  AppDataModel appData=AppDataModel();
  final TextEditingController ipAddressController = TextEditingController();
  ConnectCashier connectCashier=ConnectCashier(databaseName: 'olivetest');
  String timeString='';
  String appVersion='V1.1.0';
  String? specificVersions;
  Payments paymentsVisa=Payments();
  ResturantTables resturantTables=ResturantTables();
  Widget childSetting=CashierSettingsWidget();
  Widget childPrinter=PrinterListDefinitions();
  int cashierSettingType=1;
  bool? electronicScale = false;
  bool? automaticSync = true;
  bool? electronicScaleType = true;
  bool isFirstTimeLogin = false;
  bool firstTimeLogin = false;
  bool hideTable = false;
  bool menuOpen = true;
  double highestPriceItem=5000;
  double highestPriceInvoice=20000;
  int idOrderCashier=0;
  int lengthWeightBars=0;
  int decimalNumberScale=0;
  int correctNumberScaleCode=0;
  int lengthProductBarcode=0;
  int correctNumberScale=0,comparisonDateResult=0,
      comparisonVersionResult=0,subscriptionExpirationAlert=0,
      lastTimeSynchronization=0;
/////////////////////////
  bool? cashierShort=false,cashierDetailed=false,hideSalesDetails=false,showSalesDetails=false,addProgressive=false,
      addDescending=false,addClick=false,addWindow=false,is24hourSales=false,is12hourSales=false,showPromo=false,
      hidePromo=false,addLiter=false,toProductsScreen=false,showTableNumber=false,arLocal=false,enLocal=false,sync=false,
      syncAllProduct=false,posNotification=false,activeCpeSystem=true,catchReceiptPrinter=false,
      showTotalWithTax=false,catchReceiptPrinter80=false;
  String? timerSyncDuration="",effectiveEndDate="",currentDate="",syncDuration="",daysEndDate="";
  AppDataController({required this.sharedPreferences}){
    getAppData();
    getIsFirstTimeLogin();
    getSharedPreferencesData();
    getElectronicScaleData();
  }
  loginUser(user_Id)async{
    final usersList = await _databaseHelper.retrieveUsersFromDb('SELECT * FROM sma_users WHERE id = "$user_Id"');
    final listWarehouses = await _databaseHelper.retrieveWarehousesFromDb('SELECT * FROM sma_warehouses ');
    final listSettings = await _databaseHelper.retrieveSettingsFromDb('SELECT * FROM sma_settings ');
    final listPosSettings = await _databaseHelper.retrievePosSettingsFromDb('SELECT * FROM sma_pos_settings ');
    List<ApiKeys> apiKeysList = await _databaseHelper.retrieveApiKeysFromDb('SELECT * FROM sma_api_keys');
    if(usersList.isNotEmpty){
    appData.id=1;
    print("${usersList.last.group_id} usersList.last.group_id");
    print("${usersList.last.username} usersList.last.group_id");
    print("${usersList.last.first_name} usersList.last.group_id");
    if(usersList.last.group_id.toString()=="1"){
      usersList.last.isPrintInvoices=1;
      usersList.last.allow_discount=1;
      usersList.last.edit_price="1";
    }
    appData.billerId=usersList.last.biller_id.toString();
    appData.userId=usersList.last.id.toString();
    appData.userName=usersList.last.username.toString();
    appData.warehouseId=usersList.last.warehouse_id.toString();
    appData.maxDiscount=int.parse(usersList.last.max_discount==null?"0":usersList.last.max_discount.toString());
    appData.isPrintInvoices=int.parse(usersList.last.isPrintInvoices==null?"1":usersList.last.isPrintInvoices.toString())==1?true:false;
    appData.firstName=usersList.last.first_name.toString();
    appData.allowDiscount=int.parse(usersList.last.allow_discount==null?"0":usersList.last.allow_discount.toString())==1?true:false;
    appData.editPrice=int.parse(usersList.last.edit_price==null?"0":usersList.last.edit_price.toString())==1?true:false;
    appData.salesmanId=usersList.last.salesman_id.toString();
    appData.waiterId=usersList.last.waiter_id.toString();
    print("${usersList.last.waiter_id.toString()} usersList.last.waiter_id.toString()");
    }
//////////////////////////////////////////////////////////////////////
    if(listWarehouses.isNotEmpty){
    appData.vatRegNo =listWarehouses.first.vat_reg_no.toString();
    appData.crNo =listWarehouses.first.cr_no.toString();
    appData.phone =listWarehouses.first.phone.toString();
    appData.warehouseId =listWarehouses.first.id.toString();
    appData.warehousesName =listWarehouses.first.name.toString();
    appData.isTobacco =int.parse(listWarehouses.last.isTobacco==null?"0":listWarehouses.last.isTobacco.toString())==1?true:false;
    appData.warehouseAddress =listWarehouses.first.address.toString();
    appData.logoImageUrl =listWarehouses.first.logo_image_url.toString();
    appData.defaultPriceGroupId =listWarehouses.first.price_group_id.toString();
    }
/////////////////////////////////////////////////////////////////////////
    if(listSettings.isNotEmpty){
    appData.itemAddition=int.parse(listSettings.last.item_addition==null?"0":listSettings.last.item_addition.toString())==1?true:false;
    appData.siteName=listSettings.last.site_name.toString();
    appData.logoImage=listSettings.last.logo.toString();
    appData.logoImage2=listSettings.last.logo2.toString();
    appData.defaultCurrency=listSettings.last.default_currency.toString();
    List<Currencies> currencyList=await _databaseHelper.retrieveCurrencyFromDb('SELECT * FROM sma_currencies where code = "${appData.defaultCurrency}"');
    if(currencyList.isNotEmpty){
      appData.symbolLogoUrl=currencyList.first.symbol_logo_url.toString();
    }
    appData.isLaundry=int.parse(listSettings.last.IsLundry==null?"0":listSettings.last.IsLundry.toString())==1?true:false;
    appData.isStation=int.parse(listSettings.last.isStation==null?"0":listSettings.last.isStation.toString())==1?true:false;
    appData.defaultBiller =listSettings.first.default_biller.toString();
    appData.salesPrefix =listSettings.first.sales_prefix.toString();
    appData.isRestaurant=int.parse(listSettings.last.IsResturant==null?"0":listSettings.last.IsResturant.toString())==1?true:false;
    appData.paymentPrefix =listSettings.first.payment_prefix.toString();
    appData.returnPrefix =listSettings.first.return_prefix.toString();
    appData.tobaccoTax =int.parse(listSettings.last.tobacco_tax==null?"0":listSettings.last.tobacco_tax.toString());
    }
/////////////////////////////////////////////////////////////////////////////
    if(listPosSettings.isNotEmpty){
      appData.defaultCustomerId=listPosSettings.last.default_customer.toString();
      appData.deleteFromCart=int.parse(listPosSettings.last.AnyUserCanDeleteFromBasket==null?"0":listPosSettings.last.AnyUserCanDeleteFromBasket.toString())==1?true:false;
      appData.plusMinusFromCart=int.parse(listPosSettings.last.AnyUserCanPlusMinusFromBasket==null?"0":listPosSettings.last.AnyUserCanPlusMinusFromBasket.toString())==1?true:false;
    }
///////////////////////////////////////////////////////////////////////////////////
    final listCompanies = await _databaseHelper.retrieveCompaniesFromDb('SELECT * FROM sma_companies where group_name ="customer" AND id="${appData.defaultCustomerId}"');
    if(listCompanies.isNotEmpty){
    appData.defaultCustomerName=listCompanies.last.company.toString();
    appData.defaultCustomerPhone=listCompanies.last.phone.toString();
    print("${listCompanies.last.company} appData.company");
    }
///////////////////////////////////////////////////////////////////////////////////
    appData.apiKey = apiKeysList.isNotEmpty?apiKeysList.last.key.toString().trim():getData(key: "apikey");
    appData.warehouseCode = apiKeysList.isNotEmpty?apiKeysList.last.reference.toString().trim():getData(key: "warehouseCode");
    login=true;
    int id=await _databaseHelper.insertToTableDB("sma_data_app_use",appData.toMap());
    saveData(key: 'biller_id',value: usersList.last.biller_id.toString());
    print("loginUser");
    print("$id idididididididid");
    notifyListeners();
  }


  getAppData()async{
    List<AppDataModel> usersList = await _databaseHelper.retrieveAppDataModelFromDb('SELECT * FROM sma_data_app_use');
    if(usersList.isNotEmpty){
      appData=usersList.first;
    }
    getConnectCashier();
    login=getData(key: "biller_id")!=null?true:false;
    //appData.allowDiscount=true;
    print("${appData.toMap()} appData.toMap()");
    notifyListeners();
  }
  getConnectCashier()async{
    List<ConnectCashier> connectCashierList = await _databaseHelper.retrieveConnectCashierFromDb('SELECT * FROM sma_connect_cashier');
    if(connectCashierList.isNotEmpty){
      connectCashier=connectCashierList.first;
    }
    print("${connectCashier.toMap()} connectCashier.toMap()");
    notifyListeners();
  }
  setPaymentTypeForVisa(Payments payments){
    paymentsVisa=payments;
    saveData(key: 'cpe_setPaymentTypeForVisa',value: jsonEncode(payments.toMapPaidVisa()));
    notifyListeners();
  }

  getIsFirstTimeLogin()async{
    List<ApiKeys> apiKeysList = await _databaseHelper.retrieveApiKeysFromDb('SELECT * FROM sma_api_keys ');
    print("${apiKeysList.length} apiKeysList");
    if(apiKeysList.isNotEmpty){
      isFirstTimeLogin=false;
      firstTimeLogin=false;
    }else{
      isFirstTimeLogin=true;
      firstTimeLogin=true;
    }
    notifyListeners();
  }

  Future<dynamic> saveData ({
    required String key,
    dynamic value,
  })async
  {
    if (value is String) return await sharedPreferences.setString(key, value);
    if (value is int) return await sharedPreferences.setInt(key, value);
    if (value is bool) return await sharedPreferences.setBool(key, value);
    return await sharedPreferences.setDouble(key, value);
  }
  getData ({required String key,}) {
    return sharedPreferences.get(key);
  }
  removeDataAll(biller_id_new)async{
    if(biller_id_new==null){
      //sharedPreferences.clear();
      sharedPreferences= await SharedPreferences.getInstance();
    }
  }
  var printerData;
  int printerType=1,invoiceType=1,paperSize=42;
  String printerTypeName="";
  String ipAddress="";
  int pageSize=80;
  bool login=false;
  bool addItemToCartScreen=false;
  List<DropDownModel2> languageList = [
    DropDownModel2(id: 1,name: "AR",Ename:"ar-sa",),
    DropDownModel2(id: 2,name: "EN",Ename:"en",),
  ];
  late DropDownModel2 language=languageList.first;
  setLanguage(BuildContext context,DropDownModel2 downModel){
    language= downModel;
    setLanguageState(context,isEn: downModel.id==1?false:true,isAr: downModel.id==2?false:true);
    notifyListeners();
  }
  setElectronicScale(electronicScale,electronicScaleType,lengthProductBarcode,lengthWeightBars,correctNumberScale,decimalNumberScale,correctNumberScaleCode){
    this.electronicScale=electronicScale;
    this.electronicScaleType=electronicScaleType;
    this.lengthProductBarcode=lengthProductBarcode;
    this.lengthWeightBars=lengthWeightBars;
    this.correctNumberScale=correctNumberScale;
    this.decimalNumberScale=decimalNumberScale;
    this.correctNumberScaleCode=correctNumberScaleCode;
    sharedPreferences.setBool("electronicScale", electronicScale!);
    sharedPreferences.setBool("electronicScaleType", electronicScaleType!);
    sharedPreferences.setInt("lengthProductBarcode", lengthProductBarcode);
    sharedPreferences.setInt("lengthWeightBars", lengthWeightBars);
    sharedPreferences.setInt("correctNumberScale", correctNumberScale);
    sharedPreferences.setInt("decimalNumberScale", decimalNumberScale);
    sharedPreferences.setInt("correctNumberScaleCode", correctNumberScaleCode);
    notifyListeners();
  }
  getElectronicScaleData(){
    electronicScale=sharedPreferences.getBool("electronicScale")??false;
    electronicScaleType=sharedPreferences.getBool("electronicScaleType")??true;
    lengthProductBarcode=sharedPreferences.getInt("lengthProductBarcode")??0;
    lengthWeightBars=sharedPreferences.getInt("lengthWeightBars")??0;
    correctNumberScale=sharedPreferences.getInt("correctNumberScale")??0;
    decimalNumberScale=sharedPreferences.getInt("decimalNumberScale")??0;
    correctNumberScaleCode=sharedPreferences.getInt("correctNumberScaleCode")??0;
    notifyListeners();
  }
  setPrinterData(Printers printers){
    printerType=int.parse(printers.type.toString());
    invoiceType=int.parse(printers.char_per_line.toString());
    paperSize =int.parse(printers.paper_size.toString());
    ipAddress=printers.ip_address.toString();
    sharedPreferences.setInt("cpe_invoiceType", invoiceType);
    sharedPreferences.setInt("cpe_printerType", printerType);
    sharedPreferences.setInt("cpe_paperSize", paperSize);
    sharedPreferences.setString("cpe_ipAddress", ipAddress.toString());
    notifyListeners();
  }
  setPrinterType(value){
    printerType=value;
    saveData(key: 'tir_PrinterType',value: value);
    notifyListeners();
  }
  setResturantTables(ResturantTables res){
    resturantTables=res;
    saveData(key: 'MU_resturantTables',value: jsonEncode(resturantTables.toMap()));
    notifyListeners();
  }

  setPrinterTypeName(value){
    printerTypeName=value;
    saveData(key: 'tir_PrinterTypeName',value: value);
    notifyListeners();
  }


  setApiKey(apikey, warehouseCode){
    appData.apiKey=apikey;
    appData.warehouseCode=warehouseCode;
    saveData(key: 'warehouseCode',value: warehouseCode);
    saveData(key: 'apikey',value: apikey);
    notifyListeners();
  }
  setLogin(value){
    login=value;
    sharedPreferences.remove("biller_id");
    notifyListeners();
  }

  setAddItemToCartScreen(value){
    addItemToCartScreen=value;
    saveData(key: 'tir_addItemToCartScreen',value: value);
    notifyListeners();
  }

  getSharedPreferencesData()async{
    login=true;
    cashierShort=getData(key:"short")??true;
    cashierDetailed=getData(key:"detailed")??false;
    hideSalesDetails=getData(key:"hide_sales_details")??true;
    showSalesDetails=getData(key:"show_sales_details")??false;
    addProgressive=getData(key:"addProgressive")??false;
    addDescending=getData(key:"addDescending")??true;
    addClick=getData(key:"AddClick")??false;
    addWindow=getData(key:"AddWindow")??true;
    is24hourSales=getData(key:"is24hourSales")??false;
    is12hourSales=getData(key:"is12hourSales")??true;
    showPromo=getData(key:"showPromo")??true;
    hidePromo=getData(key:"hidePromo")??false;
    addLiter=getData(key:"addLiter")??false;
    toProductsScreen=getData(key:"toProductsScreen")??true;
    hideTable=getData(key:"MU_hideTables")??false;
    showTableNumber=getData(key:"cpe_showTableNumber")??false;
    showTotalWithTax=getData(key:"cpe_showTotalWithTax")??false;
    arLocal=getData(key:"ar")??true;
    enLocal=getData(key:"en")??false;
    activeCpeSystem=getData(key:"activeCpeSystem")??true;
    automaticSync=getData(key:"automaticSync")??true;
    sync=getData(key:"Sync")??false;
    catchReceiptPrinter80=getData(key:"catchReceiptPrinter80")??false;
    catchReceiptPrinter=getData(key:"catchReceiptPrinter")??false;
    if(!catchReceiptPrinter!){
      catchReceiptPrinter80=true;
    }
    syncAllProduct=getData(key:"syncAllProduct")??false;
    posNotification=getData(key:"PosNotification")??false;
    timerSyncDuration=getData(key:"TimerSyncDuration")??"";
    syncDuration=getData(key:"SyncDuration")??"";
    paymentsVisa=await getData(key:"cpe_setPaymentTypeForVisa")!=null?
    Payments.fromPaymentInvoice(jsonDecode(getData(key:"cpe_setPaymentTypeForVisa"))):Payments();
    resturantTables=await getData(key:"MU_resturantTables")!=null?
    ResturantTables.fromMap(jsonDecode(getData(key:"MU_resturantTables"))):ResturantTables();
    printerType=getData(key: "cpe_printerType")??0;
    invoiceType=getData(key: "cpe_invoiceType")??0;
    idOrderCashier=getData(key: "idOrderCasher")??0;
    printerTypeName=getData(key: "cpe_printerTypeName")??"";
    pageSize=getData(key: "cpe_PageSize")??80;
    printerData=getData(key: "cpe_printerData");
    paperSize=getData(key: "cpe_paperSize")??42;
    highestPriceItem=getData(key: "highestPriceItem")??5000;
    highestPriceInvoice=getData(key: "highestPriceInvoice")??20000;
    ipAddress=getData(key: "cpe_ipAddress")??"";
    login=getData(key: "biller_id")!=null?true:false;
    comparisonDateResult=compareDate();
    comparisonVersionResult=compareVersions();
    lastTimeSynchronization=compareDateSynchronization();
    notifyListeners();
  }

   setHighestPrice({required int type,required double value}) async {
    if(type==1){
      highestPriceItem=value;
      saveData(key: "highestPriceItem", value:value);
    }else{
      highestPriceInvoice=value;
      saveData(key: "highestPriceInvoice", value:value);
    }
    notifyListeners();
  }
  setSettingChild(Widget child){
    childSetting=child;
    notifyListeners();
  }
  setMenuOpen(bool value){
    menuOpen=value;
    notifyListeners();
  }
  setCashierSettingType(int value){
    cashierSettingType=value;
    if(connectCashier.type==2){
      setConnectCashierType(connectCashierTypeList.last);
    }else{
      setConnectCashierType(connectCashierTypeList.first);
    }
    notifyListeners();
  }
  restCashierSetting(){
    connectCashier=ConnectCashier(databaseName: 'olivetest');
    ipAddressController.text='';
    getConnectCashier();
    notifyListeners();
  }

  addCashierSetting()async{
    if(connectCashierType.id==1){
      connectCashier.userName=appData.userName;
    }else{
      connectCashier.allowConnect=true;
    }
    connectCashier.userId=appData.userId;
    connectCashier.type=connectCashierType.id;
    print("${connectCashier.password} connectCashier.password");
    print("${connectCashier.userName} connectCashier.userName");
    int id=await _databaseHelper.insertToTableDB("sma_connect_cashier",connectCashier.toMap());
    connectCashier.id=id;
    notifyListeners();
  }
  setLanguageState(BuildContext context,{bool isAr=false,bool isEn=false})async{
    arLocal = isAr;
    enLocal=isEn;
    saveData(key: "ar", value:arLocal!);
    saveData(key: "en", value:enLocal!);
    if(arLocal!){
      await context.setLocale(const Locale('ar', "EG"));
    }else{
      await context.setLocale(const Locale('en', 'US'));
    }
    notifyListeners();
  }
  setCashierState({bool detailed=false,bool short=false})async{
    cashierShort=short;
    cashierDetailed=detailed;
    saveData(key: "short", value:cashierShort!);
    saveData(key: "detailed", value:cashierDetailed!);
    notifyListeners();
  }
  setConnectCashierData({required int type,value})async{
    if(type==1){
      connectCashier.ipAddress=value;
    }else if(type==2){
      connectCashier.port=value;
    }else if(type==3){
      connectCashier.allowConnect=value;
    }else if(type==4){
      connectCashier.allowNotifications=value;
    }else if(type==5){
      connectCashier.userName=value;
    }else if(type==6){
      connectCashier.password=value;
    }else if(type==7){
      connectCashier.databaseName=value;
    }else if(type==8){
      connectCashier.addIp=value;
    }
    notifyListeners();
  }
  setCashierSalesDetails({bool hide=false,bool show=false})async{
    hideSalesDetails=hide;
    showSalesDetails=show;
    saveData(key: "hide_sales_details", value:hideSalesDetails!);
    saveData(key: "show_sales_details", value:showSalesDetails!);
    notifyListeners();
  }
  setAddCartState({bool value1=false,bool value2=false})async{
    addDescending=value1;
    addProgressive=value2;
    saveData(key: "addDescending", value:addDescending!);
    saveData(key: "addProgressive", value:addProgressive!);
    notifyListeners();
  }
  setCartState({bool value1=false,bool value2=false})async{
    addClick=value1;
    addWindow=value2;
    saveData(key: "AddClick", value:addClick!);
    saveData(key: "AddWindow", value:addWindow!);
    notifyListeners();
  }
  setSalesDate({bool value1=false,bool value2=false})async{
    is12hourSales=value1;
    is24hourSales=value2;
    saveData(key: "is24hourSales", value:is24hourSales!);
    saveData(key: "is12hourSales", value:is12hourSales!);
    notifyListeners();
  }
  setPromoState({bool hide=false,bool show=false})async{
    showPromo=show;
    hidePromo=hide;
    saveData(key: "showPromo", value:showPromo!);
    saveData(key: "hidePromo", value:hidePromo!);
    notifyListeners();
  }
  setAddLiterState({bool value=false})async{
    addLiter=value;
    saveData(key: "addLiter", value:addLiter!);
    notifyListeners();
  }
  setIsFirstTimeLogin({bool value=false})async{
    isFirstTimeLogin=value;
    notifyListeners();
  }
  setHideTable({bool value=false})async{
    hideTable=value;
    saveData(key: "MU_hideTables", value:hideTable!);
    notifyListeners();
  }
  setToProductsScreen({bool value=false})async{
    toProductsScreen=value;
    saveData(key: "toProductsScreen", value:toProductsScreen!);
    notifyListeners();
  }
  setShowTableNumber({bool value=false})async{
    showTableNumber=value;
    saveData(key: "cpe_showTableNumber", value:showTableNumber!);
    notifyListeners();
  }
  setShowTotalWithTax({bool value=false})async{
    showTotalWithTax=value;
    saveData(key: "cpe_showTotalWithTax", value:showTotalWithTax!);
    notifyListeners();
  }
  setSync({bool value=false})async{
    sync=value;
    saveData(key: "Sync", value:sync!);
    notifyListeners();
  }
  setCatchReceiptPrinter({bool value=false,bool is80=false,})async{
    catchReceiptPrinter=is80?!value:value;
    catchReceiptPrinter80=is80?value:!value;
    saveData(key: "catchReceiptPrinter", value:catchReceiptPrinter);
    saveData(key: "catchReceiptPrinter80", value:catchReceiptPrinter80);
    notifyListeners();
  }
  setPosNotification({bool value=false})async{
    posNotification=value;
    saveData(key: "PosNotification", value:posNotification!);
    notifyListeners();
  }
  setSyncAllProduct({bool value=false})async{
    syncAllProduct=value;
    saveData(key: "syncAllProduct", value:syncAllProduct!);
    notifyListeners();
  }
  setIdOrderCashier({required int value})async{
    idOrderCashier=value;
    saveData(key: "idOrderCasher", value:idOrderCashier!);
    notifyListeners();
  }
/////////////////////////////////

  List<DropDownModel2> connectCashierTypeList = [
    DropDownModel2(id: 1, name: "اندرويد", Ename: "ANDROID"),
    DropDownModel2(id: 2, name: "وندوز", Ename: "WINDOWS"),
  ];

  late DropDownModel2 connectCashierType=connectCashierTypeList.first;
  setConnectCashierType(DropDownModel2 downModel2){
    connectCashierType= downModel2;
    notifyListeners();
  }
  List<DropDownModel2> syncDurationList = [
    DropDownModel2(id: 1, name: "دقيقة", Ename: "Minutes"),
    DropDownModel2(id: 2, name: "ساعة", Ename: "Hours"),
    DropDownModel2(id: 3, name: "يوم", Ename: "days"),
    DropDownModel2(id: 4, name: "اسبوع", Ename: "Weeks"),
    DropDownModel2(id: 5, name: "شهر", Ename: "Months"),
  ];

  List<DropDownModel> syncDurationNumList = [];

  late DropDownModel2 syncDurationValue=syncDurationList.first;
  DropDownModel syncDurationNum=DropDownModel();

  setAutomaticSync()async{
    syncDurationValue=syncDurationList.first;
    await setSyncDuration(syncDurationList.first);
    await addSyncDuration();
    automaticSync=false;
    saveData(key: "automaticSync",value: automaticSync);
    print("setAutomaticSync");
    notifyListeners();
  }

  setSyncDuration(DropDownModel2 downModel2){
    syncDurationValue=downModel2;
    syncDurationNumList.length=0;
    if(syncDurationValue.id==1){
      for(int index=0;index<60;index++){
        if((index+1)>=15){
          syncDurationNumList.add(DropDownModel(id: index,name: "${index+1}"));
        }
      }
    }
    else if(syncDurationValue.id==2){
      for(int index=0;index<23;index++){
        syncDurationNumList.add(DropDownModel(id: index,name: "${index+1}"));
      }
    }
    else if(syncDurationValue.id==3){
      for(int index=0;index<30;index++){
        syncDurationNumList.add(DropDownModel(id: index,name: "${index+1}"));
      }
    }
    else if(syncDurationValue.id==4){
      for(int index=0;index<4;index++){
        syncDurationNumList.add(DropDownModel(id: index,name: "${index+1}"));
      }
    }
    else if(syncDurationValue.id==5){
      for(int index=0;index<12;index++){
        syncDurationNumList.add(DropDownModel(id: index,name: "${index+1}"));
      }
    }
    syncDurationNum=syncDurationNumList.first;
    notifyListeners();
  }
  setSyncDurationNum(DropDownModel downModel){
    syncDurationNum=downModel;
    notifyListeners();
  }
  setTimerSyncDuration(String value){
    timerSyncDuration=value;
    sharedPreferences.setString("TimerSyncDuration", timerSyncDuration!);
    notifyListeners();
  }

  addSyncDuration()async{
    Duration duration=Duration(minutes: 15);
    if(syncDurationValue.id==1){
      duration=Duration(minutes: int.parse(syncDurationNum.name));
      syncDuration="${syncDurationNum.name} ${LocaleKeys.minute.tr()}";
    }
    else if(syncDurationValue.id==2){
      duration=Duration(hours: int.parse(syncDurationNum.name));
      syncDuration="${syncDurationNum.name} ${LocaleKeys.hour.tr()}";
    }
    else if(syncDurationValue.id==3){
      duration=Duration(days: int.parse(syncDurationNum.name));
      syncDuration="${syncDurationNum.name} ${LocaleKeys.day.tr()}";
    }
    else if(syncDurationValue.id==4){
      duration=Duration(days: (int.parse(syncDurationNum.name)*7));
      syncDuration="${syncDurationNum.name} ${LocaleKeys.week.tr()}";
    }
    else if(syncDurationValue.id==5){
      duration=Duration(days: (int.parse(syncDurationNum.name)*30));
      syncDuration="${syncDurationNum.name} ${LocaleKeys.Month.tr()}";
    }
    if(!Platform.isWindows){
      await Workmanager().cancelByUniqueName(rescheduledTaskKey);
      await Workmanager().registerPeriodicTask(
        rescheduledTaskKey,
        rescheduledTaskKey,
        frequency:  duration,
        initialDelay: const Duration(minutes: 1),
        constraints: Constraints(networkType: NetworkType.connected),
      );
    }
    sharedPreferences.setString("SyncDuration", syncDuration!);
    notifyListeners();
  }
  createDatabaseBackup() async {
    try {
      FileSystemEntity file=await _databaseHelper.createDatabaseBackupAndShare();
      //Share.shareFiles([file!.path], text:file!.path.split('/').last);
    }catch(e){
      print(e);
    }
  }

  int compareDate(){
    int comparisonResult=0;
    String? specificDate=getData(key:"effectiveEndDate");
    DateTime currentDate1 = DateTime.now();
    this.currentDate = DateFormat('yyyy-MM-dd','en').format(currentDate1);
    DateTime currentDate = DateTime.parse(this.currentDate.toString());
    if(specificDate !="null" && specificDate !=null && specificDate !="") {
      var endDate = DateTime.parse(specificDate.toString());
      daysEndDate = endDate.difference(DateTime.now()).inDays.toString();
      effectiveEndDate=DateFormat('yyyy-MM-dd','en').format(endDate);
      comparisonResult = currentDate.compareTo(endDate);
      if (comparisonResult < 0) {
        if(int.parse(daysEndDate.toString())<30){
          subscriptionExpirationAlert=-1;
        }
        return 1;
      } else if (comparisonResult > 0) {
        return -1;
      }
    }
    return 0;
  }
  int compareDateSynchronization() {
    int comparisonResult = 0;
    String? specificDate = getData(key: "TimerSyncDuration") ?? DateTime.now().toString();
    var lastTimeSync = DateTime.parse(specificDate!);
    DateTime currentDate = DateTime.now();
    comparisonResult = lastTimeSync.difference(currentDate).inDays;
    if (comparisonResult < -365) {
      return -1;
    } else {
      return 1;
    }
  }

  int compareVersions() {
    specificVersions=getData(key:"sunmi_version");
    specificVersions??=appVersion;
    List<String> v1Parts = appVersion.replaceAll("V","").split('.');
    List<String> v2Parts = specificVersions!.replaceAll("V","").split('.');
    for (int i = 0; i < v1Parts.length; i++) {
      int v1Part = int.parse(v1Parts[i]);
      int v2Part = int.parse(v2Parts[i]);

      if (v1Part > v2Part) {
        return 1;
      } else if (v1Part < v2Part) {
        return -1;
      }
    }
    return 0;
  }
  setPrinterChild(Widget child){
    childPrinter=child;
    notifyListeners();
  }

}
