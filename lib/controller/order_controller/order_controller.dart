import 'dart:async';
import 'dart:developer';

import 'package:quroosh_menu/model/database/database_model/order_items.dart';
import 'package:quroosh_menu/model/database/database_model/orders.dart';
import 'package:quroosh_menu/model/database/database_model/sale_items.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../model/database/database_helper.dart';
import '../../model/database/database_model/companies.dart';
import '../../model/database/database_model/drop_down_model.dart';
import '../../model/database/database_model/modifiers.dart';
import '../../model/database/database_model/sales.dart';
import '../../model/database/database_model/server_message_data.dart';
import '../../model/database/sql_server_database_helper.dart';
import '../../root/root_management.dart';
import '../../services/notifications/notifications_waiter.dart';
import "package:quroosh_menu/controller/helper/core_export.dart";
import '../app_information_controller/app_data_controller.dart';
import '../cart_controller/cart_controller.dart';
import '../helper/date_converter.dart';
import '../helper/number_converter.dart';




class OrderController with ChangeNotifier {
  final DatabaseHelper _databaseHelper= DatabaseHelper();
  final SqlServerDatabaseHelper sqlServerDatabaseHelper= SqlServerDatabaseHelper();
  TextEditingController invoiceFilterController = TextEditingController();
  late Timer _timer;
  List<SaleItems> orderItemsList = [];
  List<Sales> orderList = [];
  List<Sales> _orderList = [];
  bool showInvoiceDetails=false;
  List<OrderNotification> notificationList=[];
  int notification = 0;
  bool printSizeInvoice=false;
  bool loading=false;
  int rowSize=10;
  int indexInvoiceColors=1;
  Sales order=Sales(salesDiscount: true);
  OrderData orderData=OrderData();
  Companies customer=Companies();
  Companies customerFilter=Companies(company: "الكل");
  Companies companies=Companies();
  List<DropDownModel2> invoiceStatueList=[
    DropDownModel2(id: 1,name:"الكل",Ename:"All"),
    DropDownModel2(id: 2,name:"مكتمل",Ename:"completed"),
    DropDownModel2(id: 3,name:"قيد الانتظار",Ename:"pending"),
    DropDownModel2(id: 4,name:"مرتجع",Ename:"returned"),
  ];
  late DropDownModel2 invoiceStatue=invoiceStatueList.first;
  List<DropDownModel2> orderStatueList=[
    DropDownModel2(id: 1,name:"الكل",Ename:"All"),
    DropDownModel2(id: 2,name:"مكتمل",Ename:"completed"),
    DropDownModel2(id: 3,name:"غير مكتمل",Ename:"not completed"),
  ];
  late DropDownModel2 orderStatue=orderStatueList.first;
  List<DropDownModel2> paymentStatueList=[
    DropDownModel2(id: 1,name:"الكل",Ename:"All"),
    DropDownModel2(id: 2,name:"مدفوع",Ename:"paid"),
    DropDownModel2(id: 3,name:"جزئي",Ename:"partial"),
    DropDownModel2(id: 4,name:"قيد الانتظار",Ename:"pending"),
  ];
  late DropDownModel2 paymentStatue=paymentStatueList.first;
  List<DropDownModel2> warehouseList=[
    DropDownModel2(id: 1,name:"المخزن الحالي",Ename:"Current warehouse"),
    DropDownModel2(id: 2,name:"مخزن اخر",Ename:"Another warehouse"),
  ];
  late DropDownModel2 warehouse=warehouseList.first;
  CalendarFormat calendarFormat = CalendarFormat.month;
  RangeSelectionMode rangeSelectionMode = RangeSelectionMode.toggledOn;
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;
  DateTime? rangeStart;
  DateTime? rangeEnd;

  getOrderForScreen(AppDataController appDataController,{bool first=false})async {
    var start, end;
    String saleStatueQueryServer = "and ${orderStatue.Ename=='completed'?'sale_status="Complete"':'sale_status!="Complete"'} and isWaiter=1";
    String saleStatueQuery = "and ${orderStatue.Ename=='completed'?'sale_status="completed"':'sale_status!="completed"'}";
    String customerQuery = "and customer='${customerFilter.company}'";
    String userQuery = "and created_by='${appDataController.appData.userId}'";
    String orderStatus = "and OrderStatus!=5";
    if (first) {
      start = DateConverter.dateToLocalStringOnly(DateTime.now());
      end = DateConverter.dateToLocalStringOnly(DateTime.now());
    } else if (rangeStart != null && rangeEnd != null) {
      start = DateConverter.dateToLocalStringOnly(rangeStart!);
      end = DateConverter.dateToLocalStringOnly(rangeEnd!);
    } else if (rangeStart != null) {
      start = DateConverter.dateToLocalStringOnly(rangeStart!);
      end = DateConverter.dateToLocalStringOnly(rangeEnd!);
    } else {
      start = DateConverter.dateToLocalStringOnly(DateTime.now());
      end = DateConverter.dateToLocalStringOnly(DateTime.now());
    }
    if(appDataController.connectCashier.type==1){
      orderList = await _databaseHelper.retrieveSalesFromDb(
          "SELECT * FROM sma_orders WHERE date(date) BETWEEN  '$start' and  "
              "'$end' $userQuery "
              " ${customerFilter.company != 'الكل'?customerQuery:''} "
              " ${orderStatue.name != 'الكل'?saleStatueQuery:''}  "
              "ORDER BY id DESC");
    }else{
      var sql="SELECT * FROM sma_orders WHERE CONVERT(DATE, date) BETWEEN  '$start' and  "
          "'$end' $userQuery "
          " ${customerFilter.company != 'الكل'?customerQuery:''} "
          " ${orderStatue.name != 'الكل'?saleStatueQueryServer:''} $orderStatus"
          "ORDER BY id DESC";
      orderList = await sqlServerDatabaseHelper.retrieveSalesFromDb(sql);
    }

    _orderList = orderList;
    notifyListeners();
  }

  getOrderFromServer(AppDataController appDataController,ServerSocket serverSocket)async {
    loading=true;
    var start, end;
    if (rangeStart != null && rangeEnd != null) {
      start = DateConverter.dateToLocalStringOnly(rangeStart!);
      end = DateConverter.dateToLocalStringOnly(rangeEnd!);
    } else if (rangeStart != null) {
      start = DateConverter.dateToLocalStringOnly(rangeStart!);
      end = DateConverter.dateToLocalStringOnly(rangeEnd!);
    } else {
      start = DateConverter.dateToLocalStringOnly(DateTime.now());
      end = DateConverter.dateToLocalStringOnly(DateTime.now());
    }
    orderList=await serverSocket.getOrdersFromServer(appDataController,
      userId: appDataController.appData.userId,
      waiterId: appDataController.appData.waiterId,
      starDate:start ,endDate: end,
      saleStatus: orderStatue.name != 'الكل'?orderStatue.name:null,
      customer: customerFilter.company != 'الكل'?customerFilter.company:null,
    );
    loading=false;
    if(orderList.isNotEmpty){
    _orderList = orderList;
    updateOrderStatus(orderList:orderList);

    }else{
      getOrderForScreen(appDataController);
    }
    notifyListeners();
  }

  updateOrderStatus({List<Sales>? orderList,List<OrderStatus>? orderStatusList})async{
    if(orderList!=null){
      for(var item in orderList){
        bool found=await checkOrderFound(item.reference_no,type: 2);
        if(found&&item.sale_status.toString()=="completed"){
          await setOrderStatusFromServer(orderStatus:OrderStatus(
            orderStatus: 1,
            tableId: item.table_no,
            orderId: item.reference_no,
            serverOrderId: item.id,
            userId: item.created_by,
            orderStatusType: 4,
            newOrder: true,
          ),type: 2);
        }
      }
    }else if(orderStatusList!=null){
      for(var item in orderStatusList){
        bool found=await checkOrderFound(item.orderId,type: 2);
        if(found&&item.orderStatus.toString()=="completed"){
          await setOrderStatusFromServer(orderStatus:OrderStatus(
            orderStatus: item.orderStatus,
            tableId: item.tableId,
            orderId: item.orderId,
            serverOrderId: item.serverOrderId,
            orderStatusType: 4,
            newOrder: true,
          ),type: 2);
        }
        if(found&&item.orderStatus.toString()=="5"){
          await setOrderStatusFromServer(orderStatus:OrderStatus(
            orderStatus: item.orderStatus,
            tableId: item.tableId,
            orderId: item.orderId,
            serverOrderId: item.serverOrderId,
            orderStatusType: 4,
            newOrder: true,
          ),type: 3);
        }
      }
    }
  }
  Future<List<OrderStatus>> getOrderForUpdateStatus()async{
    List<OrderStatus> orderStatusList=[];
    List<Sales> salesList =await _databaseHelper.retrieveSalesFromDb("SELECT * FROM sma_orders WHERE sale_status !='completed'");
    for(var item in salesList){
      orderStatusList.add(OrderStatus(
        orderStatus: item.sale_status,
        tableId: item.table_no,
        orderId: item.reference_no,
      ));
    }
    return orderStatusList;
  }
  setOrderStatus(CartController cartController,int  value){
    cartController.sales.orderStatus=value;
    notifyListeners();
  }
  Future<bool> addOrder(AppDataController appDataController,
      CartController cartController,BuildContext context,{bool order=false,
        bool orderUpdate=false})async{
    bool addNewOrder=true;
    try{
      await setSaleData(cartController,appDataController);
      if(orderUpdate) {
        cartController.sales.sale_status=cartController.invoiceStatueList[1].Ename;
        for(var item in cartController.saleItemsList){
          item.sale_id=cartController.sales.id;
          item.warehouse_code=appDataController.appData.warehouseCode;
          item.warehouse_id=appDataController.appData.warehouseId;
        }
        Orders orders=Orders.fromMap(cartController.sales.toMap());
        await cartController.compareOrders(appDataController.connectCashier.type==1?false:true);
        if(appDataController.connectCashier.type==1){
        await _databaseHelper.deleteTableData("sma_order_items",'sale_id = ?',[orders.id]);
        await _databaseHelper.updateTableData("sma_orders", orders.toMap(), 'id = ?',[orders.id]);
        //    await _databaseHelper.insertTableDB("sma_order_items", cartController.saleItemsList);
        Orders order=Orders.fromToServer(cartController.sales.toMap(),cartController.saleItemsList);
        orderData=OrderData(orders: order, newOrder: false,
            userName: appDataController.appData.userName,
            userId: appDataController.appData.userId);
        }else{
          await sqlServerDatabaseHelper.updateAllToOrdersDB(cartController.sales);
          await sqlServerDatabaseHelper.deleteOrderItemsDB(cartController.saleItemsDeletedList);
          await sqlServerDatabaseHelper.updateOrderItemsDB(cartController.saleItemsList);
        }
      }
      else{
        cartController.sales.sale_status=cartController.invoiceStatueList[1].Ename;
        Orders orders=Orders.fromMap(cartController.sales.toMap());
        int id=2;
        if(appDataController.connectCashier.type==1){
          id=await _databaseHelper.insertToTableDB("sma_orders", orders.toMap());
        }else{
          var start = DateConverter.dateToLocalStringOnly(DateTime.now());
          var sql="SELECT TOP 1 orderid FROM sma_orders WHERE CONVERT(DATE, date) BETWEEN  '$start' and  '$start'"
              "ORDER BY id DESC";
          print("$sql sql");
          List<Sales> orderIdLast=await sqlServerDatabaseHelper.retrieveSalesFromDb(sql);
          cartController.sales.orderid=orderIdLast.isNotEmpty?int.parse(orderIdLast.first.orderid!=null?orderIdLast.first.orderid.toString():'0')+1:1;
          var item=await sqlServerDatabaseHelper.insertToOrdersDB(cartController.sales);
          List<Sales> orderId=await sqlServerDatabaseHelper.retrieveSalesFromDb("SELECT TOP 1 id FROM sma_orders WHERE created_by = '${appDataController.appData.userId}' ORDER BY date DESC;");
          id=int.parse(orderId.first.id.toString());
        }
        cartController.sales.id=id;
        //cartController.sales.orderid=id;
        cartController.sales.reference_no='${DateTime.now().month}${DateTime.now().day}${DateTime.now().hour}${DateTime.now().second}${appDataController.appData.userId}-$id';
        orders=Orders.fromMap(cartController.sales.toMap());
        if(appDataController.connectCashier.type==1){
          await _databaseHelper.updateTableData("sma_orders", orders.toMap(), 'id = ?',[orders.id]);
        }else{
          await sqlServerDatabaseHelper.updateToOrdersDB(cartController.sales);
        }
        for(var item in cartController.saleItemsList){
          item.sale_id=id;
          item.id=null;
        }
        if(appDataController.connectCashier.type==1){
        updateOrderData(cartController,0);
        }else{
          updateOrderDataSqlServer(cartController,0);
        }
        Orders order=Orders.fromToServer(cartController.sales.toMap(),cartController.saleItemsList);
        orderData=OrderData(orders: order, newOrder: true,
            userName: appDataController.appData.userName,
            waiterId: appDataController.appData.waiterId,
            userId: appDataController.appData.userId);
        if(appDataController.connectCashier.type==2){
          for(var item in cartController.saleItemsList){
            print("${item.uPrice} saleItem.uPricesaleItem.uPrice");
          }
          await sqlServerDatabaseHelper.insertToOrderItemsDB(cartController.saleItemsList);
        }
      }
      List<OrdersItems> ordersItemsList = [];
      for(var item in cartController.saleItemsList){
        ordersItemsList.add(OrdersItems.fromMap(item.toMap()));
      }
      print("${ordersItemsList.length} ordersItemsList.length");
    if(appDataController.connectCashier.type==1){
      List<int> idList=await _databaseHelper.insertSalesItemDB3(ordersItemsList);
      List<SaleItemModifier > insertedItems = [];
      for (int i = 0; i < cartController.saleItemsList.length; i++) {
        var item = cartController.saleItemsList[i];
        if (!item.isPromo) {
          if (item.modifiers!=null&&item.modifiers!.isNotEmpty) {
            for(var modifier in item.modifiers!){
              insertedItems.add(SaleItemModifier(
                quantity: modifier.qun,
                price:modifier.price,
                saleItemId:idList[i],
                modifierId:modifier.id,
              ));
            }
          }
        }
      }
      await _databaseHelper.insertTableDB("sma_sale_item_modifiers", insertedItems);
    }
    }catch(e){
      print("$e cartController.sales.reference_no");
      print("$orderUpdate .sales.reference_no");
      if(!orderUpdate){
        cartController.sales.reference_no=null;
      }
      addNewOrder=false;
      ToastWidget.getToastModel(e.toString(), context);
    }
    notifyListeners();
    return addNewOrder;
  }

  setSaleData(CartController cartController,AppDataController appDataController){
    cartController.sales.date??=DateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'",'en').format(DateTime.now());
    cartController.sales.reference_no??='id-id${DateTime.now().year}${DateTime.now().month}${DateTime.now().day}';
    cartController.sales.sale_status=cartController.invoiceStatueList[0].Ename;
    cartController.sales.payment_status="paid";
    cartController.sales.biller_id=appDataController.appData.billerId;
    cartController.sales.biller=appDataController.appData.userName;
    cartController.sales.due_date='${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}';
    cartController.sales.created_by=appDataController.appData.userId;
    cartController.sales.api=0;
    cartController.sales.orderid??=0;
    cartController.sales.order_type=cartController.orderTypeValue.id;
    cartController.sales.warehouse_id=appDataController.appData.warehouseId;
    cartController.sales.warehouse_code=appDataController.appData.warehouseCode;
    cartController.sales.waiter_id=appDataController.appData.waiterId;
    if(cartController.sales.isReturned){
      cartController.sales.paid=-cartController.sales.paid;
      cartController.sales.grand_total=-cartController.sales.grand_total;
      cartController.sales.total_tax=-cartController.sales.total_tax;
      cartController.sales.total_discount=-cartController.sales.total_discount;
      cartController.sales.total=-cartController.sales.total;
      cartController.sales.actual_paid=-cartController.sales.actual_paid;
      cartController.sales.credit=-cartController.sales.credit;
      cartController.sales.order_tax=-cartController.sales.order_tax;
      cartController.sales.sale_status='returned';
      cartController.sales.sale_id=cartController.sales.id;
      cartController.sales.id=null;
    }else{
      cartController.sales.customer=cartController.customerValue.company??"Default";
      cartController.sales.customer_id=cartController.customerValue.id??appDataController.appData.defaultCustomerId;
    }
    notifyListeners();
  }


  addPromoItem(CartController cartController){
    List<SaleItems> saleItemsList = cartController.saleItemsList.where((user) => user.isPromo.toString().toLowerCase().contains("true".toString().toLowerCase())).toList();
    if(saleItemsList.isNotEmpty){
      for (var index = 0; index < saleItemsList.length; index++) {
        cartController.saleItemsList.remove(saleItemsList[index]);
        cartController.priceController.removeAt(0);
        cartController.quantityController.removeAt(0);
      }
      for (var index = 0; index < saleItemsList.length; index++) {
        for (var items in saleItemsList[index].promoItem!) {
          cartController.saleItemsList.add(SaleItems.fromCartMap(items.toCartMap()));
          cartController.priceController.add(TextEditingController());
          cartController.quantityController.add(TextEditingController());
        }
      }
    }
  }
  updateOrderData(CartController cartController,int status)async{
    if(cartController.sales.table_id!=null){
      var updateItem={
        "isActive":status,
      };
      await _databaseHelper.updateTableData("sma_resturant_tables", updateItem, 'id = ?',[cartController.sales.table_id]);
    }
    if(cartController.sales.emp_id!=null){
      var updateItem={
        "isActive":status,
      };
      await _databaseHelper.updateTableData("rest_emp", updateItem, 'id = ?',[cartController.sales.emp_id]);
    }
    if(status==1){
      var updateItem={
        "sale_status":"completed",
      };
      await _databaseHelper.updateTableData("sma_orders", updateItem, 'id = ?',[cartController.sales.orderid]);
    }
  }
  updateOrderDataSqlServer(CartController cartController,int status)async{
    if(cartController.sales.table_id!=null){
      await sqlServerDatabaseHelper.updateTable(
          "UPDATE sma_resturant_tables SET isActive = 0 ,StatusId = 2"
              " ,StartTime = '${cartController.sales.date}' ,"
              "OrderId = '${cartController.sales.id}' ,OrderNo='${cartController.sales.id}' "
              " WHERE id=${cartController.sales.table_id};");
    }
    if(cartController.sales.emp_id!=null){
      var updateItem={
        "isActive":0,
      };
//      await sqlServerDatabaseHelper.updateTable("rest_emp", updateItem, 'id = ?',[cartController.sales.emp_id]);
    }
  }

  deleteOrder(Sales sales)async{
    await _databaseHelper.deleteTableData("sma_orders",'id = ?',[sales.id]);
    await _databaseHelper.deleteTableData("sma_order_items",'sale_id = ?',[sales.id]);
    orderList.remove(sales);
    _orderList.remove(sales);
    notifyListeners();
  }

  setOrderForReSend({
    required AppDataController appDataController,
    required Sales sales,
    required List<SaleItems> saleItemsList
  })async{
    Orders order=Orders.fromToServer(sales.toMap(),saleItemsList);
    orderData=OrderData(orders: order, newOrder: false,
        userName: appDataController.appData.userName,
        waiterId: appDataController.appData.waiterId,
        userId: appDataController.appData.userId);
    notifyListeners();
  }
  setCalendarDate(_selectedDay,_focusedDay){
    selectedDay = _selectedDay;
    focusedDay = _focusedDay;
    rangeStart = null; // Important to clean those
    rangeEnd = null;
    rangeSelectionMode = RangeSelectionMode.toggledOff;
    notifyListeners();
  }
  setCalendarRangeDate(start,end,_focusedDay){
    selectedDay = null;
    focusedDay = _focusedDay;
    rangeStart = start;
    rangeEnd = end;
    rangeSelectionMode = RangeSelectionMode.toggledOn;
    notifyListeners();
  }
  setCalendarFormat(format){
    calendarFormat=format;
    notifyListeners();
  }
  setFocusedDay(_focusedDay){
    focusedDay=_focusedDay;
    notifyListeners();
  }
  setWarehouse(DropDownModel2 downModel2){
    warehouse=downModel2;
    notifyListeners();
  }
  setCustomerFilter(Companies customer){
    customerFilter=customer;
    notifyListeners();
  }
  setOrderStatue(DropDownModel2 invoiceStatues){
    orderStatue=invoiceStatues;
    notifyListeners();
  }

  setOrderData(Sales invoices,ServerSocket serverSocket,AppDataController appDataController)async{
    print("${invoices.toMap()}");
    if(appDataController.connectCashier.type==1){
      if(await NetworkCheckerImplement().getLocalIPAddress()!=''){
        orderItemsList=await serverSocket.getOrderItemsFromServer(appDataController, invoices.id.toString());
      }else{
        orderItemsList=await _databaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_order_items where sale_id='${invoices.id}'");
      }
      if(orderItemsList.isEmpty){
        List<Sales>  ordersItem = await _databaseHelper.retrieveSalesFromDb(
            "SELECT * FROM sma_orders WHERE reference_no='${invoices.reference_no}'");
        if(ordersItem.isNotEmpty){
          orderItemsList=await _databaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_order_items where sale_id='${ordersItem.first.id}'");
        }
      }
    }else{
      orderItemsList=await sqlServerDatabaseHelper.retrieveSaleItemsFromDb("SELECT * FROM sma_order_items where order_id='${invoices.id}'");
    }
    for(var item in orderItemsList){
      print("${item.toMap()}");
    }
    order=invoices;
    notifyListeners();
  }

  setOrderStatusInServer(OrderStatus orderStatus)async{
    if(orderStatus.orderStatusType.toString()=='1'){
      var updateItem={
        "sent":orderStatus.orderStatus,
        "server_order_id":orderStatus.serverOrderId,
      };
      await _databaseHelper.updateTableData("sma_orders", updateItem, 'reference_no = ?',[orderStatus.orderId]);
    }else if(orderStatus.orderStatusType.toString()=='2'){
      var updateItem={
        "accepted":1,
        "server_order_id":orderStatus.serverOrderId,
        "sent":1,
      };
      await _databaseHelper.updateTableData("sma_orders", updateItem, 'reference_no = ?',[orderStatus.orderId]);
    }else if(orderStatus.orderStatusType.toString()=='3'){
      var updateItem={
        "sale_status":orderStatus.orderStatus,
        "server_order_id":orderStatus.serverOrderId,
        "sent":1,
      };
      await _databaseHelper.updateTableData("sma_orders", updateItem, 'reference_no = ?',[orderStatus.orderId]);
      if(orderStatus.newOrder){
        NotificationService().showNotification(title: 'مرحبا', body:'لقد تم اكمال طلبك رقم ${orderStatus.serverOrderId}( طاولة ${orderStatus.tableId??""})');
        setOrderNotification(orderStatus: orderStatus);
      }
    }else if(orderStatus.orderStatusType.toString()=="4"){
      var updateItem={
        "sale_status":orderStatus.orderStatus,
        "accepted":1,
        "sent":1,
        "server_order_id":orderStatus.serverOrderId,
      };
      await _databaseHelper.updateTableData("sma_orders", updateItem, 'reference_no = ?',[orderStatus.orderId]);
      if(orderStatus.newOrder){
        NotificationService().showNotification(title: 'مرحبا', body:'لقد تم اكمال طلبك رقم ${orderStatus.serverOrderId}( طاولة ${orderStatus.tableId??""})');
        setOrderNotification(orderStatus: orderStatus);
      }
    }
  }

  setOrderStatusFromServer({required OrderStatus orderStatus,int type=1})async{
    if(type==1){
    if(orderStatus.orderStatus.toString()=='1'){
      var updateItem={
        "sent":orderStatus.orderStatus,
        "server_order_id":orderStatus.serverOrderId,
      };
      await _databaseHelper.updateTableData("sma_orders", updateItem, 'reference_no = ?',[orderStatus.orderId]);
    }
    }else if(type==3){
      List<Sales> orderStatusList = await _databaseHelper.retrieveSalesFromDb("SELECT * FROM sma_orders WHERE reference_no='${orderStatus.orderId}'");
      if(orderStatusList.isNotEmpty){
        await _databaseHelper.deleteTableData("sma_orders",'id = ?',[orderStatusList.first.id]);
        await _databaseHelper.deleteTableData("sma_order_items",'sale_id = ?',[orderStatusList.first.id]);
      }
    }else{
      var updateItem={
        "sale_status":"completed",
        "accepted":1,
        "sent":1,
      };
      await _databaseHelper.updateTableData("sma_orders", updateItem, 'reference_no = ?',[orderStatus.orderId]);
      if(orderStatus.newOrder){
        NotificationService().showNotification(title: 'مرحبا', body:'لقد تم اكمال طلبك رقم ${orderStatus.serverOrderId}( طاولة ${orderStatus.tableId??""})');
        setOrderNotification(orderStatus: orderStatus);
      }
    }
  }

  Future<void> onRefreshOrder(AppDataController appDataController,ServerSocket serverSocket,OrderController orderController)async{
    if(await NetworkCheckerImplement().getLocalIPAddress()!=''&& appDataController.connectCashier.type==1){
      await getOrderFromServer(appDataController,serverSocket);
    }else{
      await getOrderForScreen(appDataController);
    }
    return Future.delayed(Duration(milliseconds: 500));
  }
  restInvoice(){
    orderList = [];
    _orderList = [];
    notifyListeners();
  }
  restData({bool rePrint=false}){
    invoiceFilterController.text ="";
    orderItemsList = [];
    order=Sales(salesDiscount: true);
    customer=Companies();
    companies=Companies();
    printSizeInvoice=false;
    if(!rePrint){
      orderList = [];
      _orderList = [];
    }
    notifyListeners();
  }

  restDate(){
    warehouse=warehouseList.first;
    calendarFormat = CalendarFormat.month;
    rangeSelectionMode = RangeSelectionMode.toggledOn;
    focusedDay = DateTime.now();
    selectedDay=null;
    rangeStart=null;
    rangeEnd=null;
    customerFilter=Companies(company: "الكل");
    orderStatue=orderStatueList.first;
    invoiceStatue=invoiceStatueList.first;
    paymentStatue=paymentStatueList.first;
    notifyListeners();
  }

  setOrderNotification({int type=1,OrderStatus? orderStatus}){
    if(type==1){
      notificationList.insert(0,OrderNotification(orderStatus: orderStatus!.orderStatus,
        orderId: orderStatus.serverOrderId,
        orderStatusType: orderStatus.orderStatusType,
        tableId: orderStatus.tableId,
        see: true,
        date: DateTime.now().toString(),
      ));
    }else{
      for(var item in notificationList){
        item.see=false;
      }
    }
    List<OrderNotification> notificationLists = notificationList.where((element) => element.see).toList();
    notification=notificationLists.length;
    notifyListeners();
  }

  Future<List<OrderData>> resendAllOrder(AppDataController appDataController)async{
    List<OrderData> orderDataList=[];
    List<Sales> salesList=await _databaseHelper.retrieveSalesFromDb('SELECT * FROM sma_orders  where sent=0');
    for(var item in salesList){
      List<SaleItems> invoiceItemsList = await _databaseHelper.retrieveSaleItemsFromDb('SELECT * FROM sma_order_items WHERE sale_id = "${item.id}"');
      Orders order=Orders.fromToServer(item.toMap(),invoiceItemsList);
      OrderData orderData=OrderData(orders: order, newOrder: true,
          userName: appDataController.appData.userName,
          waiterId: appDataController.appData.waiterId,
          userId: appDataController.appData.userId);
      orderDataList.add(orderData);
    }
    return orderDataList;
  }
  Future<List<Orders>> resendUnSendOrders()async{
    List<Orders> orderDataList=[];
    List<Sales> salesList=await _databaseHelper.retrieveSalesFromDb('SELECT * FROM sma_orders  where sent=0');
    for(var item in salesList){
      List<SaleItems> invoiceItemsList = await _databaseHelper.retrieveSaleItemsFromDb('SELECT * FROM sma_order_items WHERE sale_id = "${item.id}"');
      Orders order=Orders.fromToServer(item.toMap(),invoiceItemsList);
      orderDataList.add(order);
    }
    return orderDataList;
  }
  Future<List<OrderStatus>> resendAllStatusOrder()async{
    List<OrderStatus> orderStatusList=[];
    List<Sales> salesList=await _databaseHelper.retrieveSalesFromDb('SELECT * FROM sma_orders  where sent!=0 and sale_status!="completed"');
    for(var item in salesList){
      OrderStatus orderData=OrderStatus(
        orderStatus: item.sale_status,
        tableId: item.table_id,
        orderId: item.reference_no,
        orderStatusType: 1,
        serverOrderId: item.id,
        userId: item.created_by,
        newOrder: false,
      );
      orderStatusList.add(orderData);
    }
    return orderStatusList;
  }

  Future<bool>checkOrderFound(referenceNo,{int type=1})async{
    List<Sales> orderStatusList = await _databaseHelper.retrieveSalesFromDb("SELECT * FROM sma_orders WHERE reference_no='$referenceNo'");
    if(orderStatusList.isNotEmpty){
      if(type==1){
        return true;
      }else{
        if(orderStatusList.first.sale_status.toString()=="completed"){
          return false;
        }else{
          return true;
        }
      }
    }else{
      return false;
    }
  }
  Future<bool>checkOrderSend(referenceNo)async{
    await Future.delayed(Duration(seconds: 1));
    List<Sales> orderStatusList = await _databaseHelper.retrieveSalesFromDb("SELECT * FROM sma_orders WHERE reference_no='$referenceNo'");
    if(orderStatusList.isNotEmpty){
      if(orderStatusList.first.sent.toString()=="0"){
        return false;
      }else{
        return true;
      }
    }else{
      return false;
    }
  }

  startCheckOrders(AppDataController appDataController){
    if(appDataController.connectCashier.type==1){
      if(!timerActive()){
        _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
          checkConditionTimer();
          sendUnSendOrders();
        });
      }
    }
  }
  bool timerActive(){
    bool isActive=false;
    try{
      if(_timer.isActive){
        isActive=true;
      }else{
        isActive=false;
      }
    }catch(e){
      isActive=false;
    }
    return isActive;
  }
  checkConditionTimer(){
    BuildContext? context=rootNavigatorKey.currentContext;
    AppDataController appDataController=Provider.of(context!,listen: false);
    ServerSocket serverSocket=Provider.of(context,listen: false);
    OrderController orderController=Provider.of(context,listen: false);
    if(appDataController.connectCashier.type==1){
      serverSocket.checkOrdersFromServer(appDataController,orderController);
    }
  }
  sendUnSendOrders(){
    BuildContext? context=rootNavigatorKey.currentContext;
    AppDataController appDataController=Provider.of(context!,listen: false);
    ServerSocket serverSocket=Provider.of(context,listen: false);
    if(appDataController.connectCashier.type==1){
      serverSocket.sendUnSendOrdersToServer(appDataController);
    }
  }
  void ordersFilter(String enteredKeyword) {
    List<Sales> results = [];
    if (enteredKeyword.isEmpty) {
      results = _orderList;
    } else {
      results = _orderList.where((item) => item.customer.toString().toLowerCase().contains(enteredKeyword.toString().toLowerCase())).isNotEmpty?_orderList.where((item) => item.customer.toString().toLowerCase().
      contains(enteredKeyword.toString().toLowerCase())).toList():_orderList.where((item) => item.reference_no.toString().toLowerCase().
      contains(enteredKeyword.toString().toLowerCase())).isNotEmpty?_orderList.where((item) => item.reference_no.toString().toLowerCase().
      contains(enteredKeyword.toString().toLowerCase())).toList():_orderList.where((item) => item.id.toString().toLowerCase().
      contains(enteredKeyword.toString().toLowerCase())).toList();
    }
    orderList = results;
    notifyListeners();
  }

}
