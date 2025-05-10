import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/model/database/database_model/Printers.dart';
import 'package:quroosh_menu/model/database/database_model/bluetooth_device.dart';
import 'package:quroosh_menu/model/database/database_model/drop_down_model.dart';
import '../../../model/t_keys.g.dart';
import '../../model/database/database_model/categories.dart';
import '../../model/database/database_model/printing_stream.dart';
import '../../model/database/database_model/printing_stream_categories_and_products.dart';
import '../../model/database/database_model/products.dart';




class PrinterController with ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
//add New printer
  BluetoothDevicePrint bluetoothDevicePrint=BluetoothDevicePrint();
  PdfDevicePrint pdfDevicePrint=PdfDevicePrint();
  List<Printers> printersList = [];
  List<Printers> _printersList = [];
  final printerNameController = TextEditingController();
  final profileController = TextEditingController();
  final ipAddressController = TextEditingController();
  final paperSizeController = TextEditingController();
  final printerFilterController = TextEditingController();

  bool paperSize80 = false;
  bool paperSize58 = true;

  List<DropDownModel> printerTypeList = [
    DropDownModel(id: 1, name:LocaleKeys.wifi_printer.tr()),
    DropDownModel(id: 2, name:LocaleKeys.bluetooth_printer.tr()),
    DropDownModel(id: 3, name:LocaleKeys.sunmi_printer.tr()),
    DropDownModel(id: 4, name:LocaleKeys.imin_printer.tr()),
    DropDownModel(id: 5, name:"${LocaleKeys.bluetooth_printer.tr()} 2"),
  ];
  late DropDownModel printerTypeValue=printerTypeList.first;
  double paperSize=35.0;
  double paperWidth = 35*10;
  late double paperHeight = paperWidth/23;
  late double paperFontSize = paperWidth/9;

  Printers printers=Printers();

  addNewPrinter()async {
    var ipAddress;
    if (printerTypeValue.id == 2 || printerTypeValue.id == 5) {
      ipAddress = await _databaseHelper.insertToTableDB(
          "pos_printing_bluetooth_device", bluetoothDevicePrint.toMap());
    } else if (printerTypeValue.id == 3) {

    } else {
      ipAddress = ipAddressController.text;
    }
    printers.title = printerNameController.text;
    printers.type = printerTypeValue.name;
    printers.ip_address = ipAddress;
    printers.IsDefualt = 0;
    printers.SecondPrinter = 1;
    printers.profile = profileController.text;
    printers.paper_size = paperSize;
    print("${printers.SecondPrinter} printers.SecondPrinter");
    print("${printers.IsDefualt} printers.IsDefualt");
    int id = await _databaseHelper.insertToTableDB("sma_printers", printers.toMap());
    if(printers.id==null){
      printers.id = id;
      await addNewPrintingStream();
    }
  }
  setPaperSizes(va){
    paperSize=va;
    notifyListeners();
  }


  setMacAddress(BluetoothPrinters blueDevices){
    bluetoothDevicePrint=BluetoothDevicePrint();
    bluetoothDevicePrint=BluetoothDevicePrint(address: blueDevices.address, name: blueDevices.name, type: 0,);
    notifyListeners();
  }



  setPrinterTypeValue(DropDownModel downModel){
    printerTypeValue=downModel;
    if(downModel.id==3||downModel.id==4){
      setPaperSize(false);
      setPaperSizes(19.0);
    }else{
      setPaperSizes(35.0);
    }
    notifyListeners();
  }

  setPaperSize(bool value){
    paperSize80=value;
    paperSize58=!value;
    paperSizeController.text="";
    notifyListeners();
  }
  setInvoiceType(bool value){
    printers.char_per_line==1?printers.char_per_line=0:printers.char_per_line=1;
    notifyListeners();
  }

  setPrinter(Printers printer)async{
    printers=Printers.fromMap(printer.toMap());
    printerNameController.text=printers.title;
    printerTypeValue.name=printers.type;
    profileController.text=printers.profile;
    paperSize=double.parse(printers.paper_size.toString());
    setIpAddress();
    printingStreamList=await _databaseHelper.retrievePrintingStreamFromDb('SELECT * FROM pos_printing_stream where printerID="${printer.id}"');
    if(printingStreamList.isNotEmpty){
      await setPrintingStream(printingStreamList.first);
    }
    notifyListeners();
  }
  setIpAddress(){
    List<DropDownModel> results = printerTypeList.where((user) => user.name.toString()==printers.type.toString()).toList();
    if(results.isNotEmpty){
      printerTypeValue=results.first;
    }else{
      printerTypeValue.name=printers.type;
    }
    if(printerTypeValue.id==1||printerTypeValue.id==7){
      ipAddressController.text = printers.ip_address.toString();
    }
  }
  setPrinterSetting(Printers printer){
    printers=Printers.fromMap(printer.toMap());
    notifyListeners();
  }
  getAllPrinter()async{
    printersList=await _databaseHelper.retrievePrintersFromDb('SELECT * FROM sma_printers');
    _printersList=printersList;
    notifyListeners();
  }
  deletePrinting(Printers stream)async{
    await _databaseHelper.deleteTableData("sma_printers", "id=?",[stream.id]);
    printersList.remove(stream);
    _printersList.remove(stream);
    notifyListeners();
  }
  void printersFilter(String enteredKeyword) {
    List<Printers> results = [];
    if (enteredKeyword.isEmpty) {
      results = _printersList;
    } else {
      results = _printersList
          .where((user) =>
          user.title.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    printersList = results;
    notifyListeners();
  }
  restAddPrinter(){
    bluetoothDevicePrint=BluetoothDevicePrint();
    pdfDevicePrint=PdfDevicePrint();
    printerNameController.text="";
    profileController.text="";
    ipAddressController.text="";
    paperSizeController.text="";
    printerFilterController.text="";
    paperSize80 = false;
    paperSize58 = true;
    printerTypeValue=printerTypeList.first;
    paperSize=19;
    printers=Printers();
    notifyListeners();
  }



  //add New printer setting


  List<PrintingStream> printingStreamList = [];
  List<PrintingStream> _printingStreamList = [];
  PrintingStream printingStream = PrintingStream();
  final namePrintingStreamController = TextEditingController();
  final printingCountController = TextEditingController();
  final printingStreamFilterController = TextEditingController();
  List<DropDownModel> allGroupsList = [
    DropDownModel(id: 1, name:LocaleKeys.Yes.tr()),
    DropDownModel(id: 0, name:LocaleKeys.No.tr()),
  ];
  late DropDownModel allGroupsValue=allGroupsList.first;
  List<DropDownModel> printerStreamTypeList = [
    DropDownModel(id: 1, name:LocaleKeys.invoices.tr()),
    DropDownModel(id: 0, name:LocaleKeys.kitchen_printer.tr()),
  ];
  late DropDownModel printerStreamTypeValue=printerStreamTypeList.first;

  getAllPrinterStream()async{
    printingStreamList=await _databaseHelper.retrievePrintingStreamFromDb('SELECT * FROM pos_printing_stream');
    _printingStreamList=printingStreamList;
    notifyListeners();
  }
  addNewPrintingStream()async{
    printingStream=PrintingStream();
    printingStream.name=namePrintingStreamController.text;
    printingStream.invoice=printerStreamTypeValue.id;
    printingStream.allcategories=allGroupsValue.id;
    printingStream.productcount=printingCountController.text;
    printingStream.printerID=printers.id;
    int id= await _databaseHelper.insertToTableDB("pos_printing_stream",printingStream.toMap());
    printingStream.id=id;
    if(allGroupsValue.id==0){
      await deletePrintingStreamCategoriesDB();
      await deletePrintingStreamProductsDB();
      await addPrintingStreamProducts();
      await addPrintingStreamCategories();
      restProductsAddedList();
      restCategoriesAddedList();
    }
    notifyListeners();
  }
  setPrintingStream(PrintingStream stream,{bool forAll=true})async{
    printingStream=PrintingStream.fromMap(stream.toMap());
    if(forAll) {
      namePrintingStreamController.text = printingStream.name;
      printerStreamTypeValue.id = printingStream.invoice;
      allGroupsValue = allGroupsList.first.id.toString()==printingStream.allcategories.toString()?allGroupsList.first:allGroupsList.last;
      printingCountController.text  = printingStream.productcount.toString();
      printers.id= printingStream.printerID;
    }
    print("${printingStream.allcategories}");
    if(allGroupsValue.id==0){
      getProductsAdded();
      getCategoriesAdded();
    }
   notifyListeners();
  }
  setAllGroups(DropDownModel downModel){
    allGroupsValue=downModel;
  notifyListeners();
  }
  setPrinterStreamType(DropDownModel downModel){
    printerStreamTypeValue=downModel;
    notifyListeners();
  }
  deletePrintingStream(PrintingStream stream)async{
    await _databaseHelper.deleteTableData("pos_printing_stream", "id=?",[stream.id]);
    printingStreamList.remove(stream);
    _printingStreamList.remove(stream);
    notifyListeners();
  }
  void printingStreamFilter(String enteredKeyword) {
    List<PrintingStream> results = [];
    if (enteredKeyword.isEmpty) {
      // if the search field is empty or only contains white-space, we'll display all users
      results = _printingStreamList;
    } else {
      results = _printingStreamList
          .where((user) =>
          user.name.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
      // we use the toLowerCase() method to make it case-insensitive
    }
    // Refresh the UI
    printingStreamList = results;
    notifyListeners();
  }
  restPrintingStream(){
    printingStream = PrintingStream();
    namePrintingStreamController.text = "";
    printingCountController.text = "";
    printerStreamTypeValue=printerStreamTypeList.first;
    allGroupsValue=allGroupsList.first;
    notifyListeners();
  }

//add New printer
  int addProductsType = 1;

  List<Products> _productsList = [];
  List<Products> productsList = [];
  bool loading = true;
  int offset = 0;
  List<Products> _productsAddedList = [];
  List<Products> productsAddedList = [];
  List<Categories> categoriesList=[];
  List<Categories> categoriesAddedList=[];
  List<Categories> _categoriesList=[];
  List<Categories> _categoriesAddedList=[];
  final productsAddedFilterController = TextEditingController();
  final productsFilterController = TextEditingController();
  final categoriesAddedFilterController = TextEditingController();
  final categoriesFilterController = TextEditingController();

  setAddCategoriesList(index){
    if(categoriesList[index].addCategory==null) {
      categoriesList[index].addCategory=true;
      int i = _categoriesList.indexWhere((product) => product.id == categoriesList[index].id);
      _categoriesList[i].addCategory=categoriesList[index].addCategory;
    }else{
      categoriesList[index].addCategory=!categoriesList[index].addCategory!;
      int i = _categoriesList.indexWhere((product) => product.id == categoriesList[index].id);
      _categoriesList[i].addCategory=categoriesList[index].addCategory;
    }
    notifyListeners();
  }
  setAddedCategoriesList(index){
    if(categoriesList[index].addCategory==null) {
      categoriesAddedList[index].addCategory=true;
      int i = _categoriesAddedList.indexWhere((product) => product.id == categoriesAddedList[index].id);
      _categoriesAddedList[i].addCategory=categoriesAddedList[index].addCategory;
    }else{
      categoriesAddedList[index].addCategory=!categoriesAddedList[index].addCategory!;
      int i = _categoriesAddedList.indexWhere((product) => product.id == categoriesAddedList[index].id);
      _categoriesAddedList[i].addCategory=categoriesAddedList[index].addCategory;
    }
    notifyListeners();
  }

  setType(int value){
    addProductsType=value;
    notifyListeners();
  }
  setAddProductList(index){
    if(productsList[index].addProduct==null){
      productsList[index].addProduct=true;
      int i = _productsList.indexWhere((product) => product.id == productsList[index].id);
      _productsList[i].addProduct=productsList[index].addProduct;
    }else{
      productsList[index].addProduct=!productsList[index].addProduct!;
      int i = _productsList.indexWhere((product) => product.id == productsList[index].id);
      _productsList[i].addProduct=productsList[index].addProduct;
    }
    notifyListeners();
  }
  setAddedProductList(index){
    if(productsAddedList[index].addProduct==null){
      productsAddedList[index].addProduct=true;
      int i = _productsAddedList.indexWhere((product) => product.id == productsAddedList[index].id);
      _productsAddedList[i].addProduct=productsAddedList[index].addProduct;
    }else{
      productsAddedList[index].addProduct=!productsAddedList[index].addProduct!;
      int i = _productsAddedList.indexWhere((product) => product.id == productsAddedList[index].id);
      _productsAddedList[i].addProduct=productsAddedList[index].addProduct;
    }
    notifyListeners();
  }



  void categoriesFilter(String enteredKeyword) {
    List<Categories> results = [];
    if (enteredKeyword.isEmpty) {
      // if the search field is empty or only contains white-space, we'll display all users
      results = _categoriesList;
    } else {
      results = _categoriesList
          .where((user) =>
          user.name.toString().toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
      // we use the toLowerCase() method to make it case-insensitive
    }
    // Refresh the UI
    categoriesList = results;
    notifyListeners();
  }
  void categoriesAddedFilter(String enteredKeyword) {
    List<Categories> results = [];
    if (enteredKeyword.isEmpty) {
      // if the search field is empty or only contains white-space, we'll display all users
      results = _categoriesAddedList;
    } else {
      results = _categoriesAddedList
          .where((user) =>
          user.name.toString().toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
      // we use the toLowerCase() method to make it case-insensitive
    }
    // Refresh the UI
    categoriesAddedList = results;
    notifyListeners();
  }

  void productsAddedFilter(String enteredKeyword) async{
    List<Products> results = [];
    if (enteredKeyword.isEmpty) {
      results = _productsAddedList;
    } else {
      results = _productsAddedList
          .where((user) {
        return
          user.name.toString().toLowerCase().contains(enteredKeyword.toLowerCase());
      }).isNotEmpty?_productsAddedList
          .where((user) {
        return
          user.name.toString().toLowerCase().contains(enteredKeyword.toLowerCase());
      })
          .toList():_productsAddedList
          .where((user) {
        return
          user.code.toString().toLowerCase().contains(enteredKeyword.toLowerCase());
      })
          .toList();
    }
    productsAddedList = results;
    notifyListeners();
  }

  void productsFilter(String enteredKeyword) async{
    List<Products> results = [];
    if (enteredKeyword.isEmpty) {
      results = _productsList;
    } else {
      results = _productsList
          .where((user) {
        return
          user.name.toString().toLowerCase().contains(enteredKeyword.toLowerCase());
      }).isNotEmpty?_productsList
          .where((user) {
        return
          user.name.toString().toLowerCase().contains(enteredKeyword.toLowerCase());
      })
          .toList():_productsList
          .where((user) {
        return
          user.code.toString().toLowerCase().contains(enteredKeyword.toString().toLowerCase());
      })
          .toList();
    }
    if(results.isEmpty){
      _productsList=await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products WHERE name LIKE "%$enteredKeyword%" OR code LIKE "%$enteredKeyword%"');
      results=_productsList;
    }
    productsList = results;
    notifyListeners();
  }
  ScrollController scrollController = ScrollController();
  void handleNext() {
    scrollController.addListener(() async {
      if (scrollController.position.maxScrollExtent ==
          scrollController.position.pixels) {
        fetchData(offset);
      }
    });
  }
  fetchData(LIMIT)async{
    List<Products> products= await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products LIMIT 100 OFFSET $LIMIT ');
    productsList=productsList+products;
    _productsList=productsList;
    int localOffset = offset + 100;
    loading = false;
    offset = localOffset;
    notifyListeners();
  }

  getProducts(LIMIT)async{
    productsList= await _databaseHelper.retrieveAllProductsFromDb('SELECT * FROM sma_products LIMIT 100 OFFSET $LIMIT ');
    _productsList=productsList;
    notifyListeners();
  }
  getProductsAdded()async{
    if(printingStream.id!=null) {
      productsAddedList = await _databaseHelper.retrieveAllProductsFromDb(
          'select * from sma_products a,pos_printing_stream_products b where b.streamID ="${printingStream
              .id}" ''and a.id = b.productId');
      _productsAddedList = productsAddedList;
    }
    notifyListeners();
  }
  getCategories()async{
    categoriesList = await _databaseHelper.retrieveCategoriesFromDb('SELECT * FROM sma_categories');
    _categoriesList=categoriesList;
    notifyListeners();
  }
  getCategoriesAdded()async{
    if(printingStream.id!=null){
    categoriesAddedList = await _databaseHelper.retrieveCategoriesFromDb('select * from sma_categories a,pos_printing_stream_categories b where b.streamID ="${printingStream.id}" '
        'and a.id = b.categoryID');
    _categoriesAddedList=categoriesAddedList;
    }
    notifyListeners();
  }

  addPrintingStreamProducts()async{
    for(var item in _productsAddedList) {
        PrintingStreamProducts products = PrintingStreamProducts(streamID: printingStream.id, productId: item.id);
        await _databaseHelper.insertToTableDB("pos_printing_stream_products",products.toMap());
    }
    notifyListeners();
  }
  deletePrintingStreamProductsDB()async{
    await _databaseHelper.deleteTableData("pos_printing_stream_products",'streamID = ?',[printingStream.id]);
    notifyListeners();
  }

  addPrintingStreamProductsToList()async{
    List<Products> filteredList = _productsList.where((product) => product.addProduct == true).toList();
    for(var item in filteredList) {
      List<Products> filteredL = _productsAddedList.where((product) => product.id.toString().toLowerCase().contains(item.id.toString().toLowerCase())).toList();
      if(filteredL.isEmpty){
        _productsAddedList.add(item);
      }
    }
    productsAddedList=_productsAddedList;
    printingStreamProductsCancel();
    notifyListeners();
  }
  addPrintingStreamCategories()async{
    for(var item in _categoriesAddedList) {
        PrintingStreamCategories printingStreamCategories =PrintingStreamCategories(streamID:printingStream.id,categoryID:item.id );
        await _databaseHelper.insertToTableDB("pos_printing_stream_categories",printingStreamCategories.toMap());
    }
    notifyListeners();
  }
  deletePrintingStreamCategoriesDB()async{
    await _databaseHelper.deleteTableData("pos_printing_stream_categories",'streamID = ?',[printingStream.id]);
    notifyListeners();
  }
  addPrintingStreamCategoriesToList()async{
    List<Categories> filteredList = _categoriesList.where((product) => product.addCategory == true).toList();
    for(var item in filteredList) {
      List<Categories> filteredL = _categoriesAddedList.where((product) => product.id.toString().toLowerCase().contains(item.id.toString().toLowerCase())).toList();
      if(filteredL.isEmpty){
        _categoriesAddedList.add(item);
      }
    }
    categoriesAddedList=_categoriesAddedList;
    printingStreamCategoriesCancel();
    notifyListeners();
  }
  restCategoriesAddedList(){
    _categoriesAddedList.length=0;
    categoriesAddedList.length=0;
    notifyListeners();
  }
  deletePrintingStreamProducts()async{
    List<Products> filteredList = _productsAddedList.where((product) => product.addProduct == true).toList();
    await _databaseHelper.deleteTableDataAll(filteredList,printingStream.id);
    _productsAddedList.removeWhere((product) => product.addProduct == true);
    productsAddedList.removeWhere((product) => product.addProduct == true);
    printingStreamProductsAddedCancel();
    notifyListeners();
  }
  deletePrintingStreamCategories()async{
    List<Categories> filteredList = _categoriesAddedList.where((product) => product.addCategory == true).toList();
    await _databaseHelper.deleteDatabaseCategories(filteredList,printingStream.id);
    _categoriesAddedList.removeWhere((product) => product.addCategory == true);
    categoriesAddedList.removeWhere((product) => product.addCategory == true);
    printingStreamCategoriesAddedCancel();
    notifyListeners();
  }
  printingStreamProductsCancel()async{
    productsList.map((product) {
      if (product.addProduct == true) {
        product.addProduct = false;
      }
      return product;
    }).toList();
    _productsList.map((product) {
      if (product.addProduct == true) {
        product.addProduct = false;
      }
      return product;
    }).toList();
    notifyListeners();
  }
  printingStreamProductsAddedCancel()async{
    productsAddedList.map((product) {
      if (product.addProduct == true) {
        product.addProduct = false;
      }
      return product;
    }).toList();
    _productsAddedList.map((product) {
      if (product.addProduct == true) {
        product.addProduct = false;
      }
      return product;
    }).toList();
    notifyListeners();
  }
  restProductsAddedList(){
    _productsAddedList.length=0;
    productsAddedList.length=0;
    notifyListeners();
  }
  printingStreamCategoriesCancel()async{
    categoriesList.map((product) {
      if (product.addCategory == true) {
        product.addCategory = false;
      }
      return product;
    }).toList();
    _categoriesList.map((product) {
      if (product.addCategory == true) {
        product.addCategory = false;
      }
      return product;
    }).toList();
    notifyListeners();
  }
  setPaperSizeTest(value){
    paperSize=value;
    paperWidth=paperSize*10;
    paperFontSize=paperWidth/23;
    paperHeight=paperWidth/9;
    notifyListeners();
  }
  printingStreamCategoriesAddedCancel()async{
    categoriesAddedList.map((product) {
      if (product.addCategory == true) {
        product.addCategory = false;
      }
      return product;
    }).toList();
    _categoriesAddedList.map((product) {
      if (product.addCategory == true) {
        product.addCategory = false;
      }
      return product;
    }).toList();
    notifyListeners();
  }
}