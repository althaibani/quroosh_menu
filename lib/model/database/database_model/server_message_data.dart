import 'package:quroosh_menu/model/database/database_model/resturant_tables.dart';
import 'package:quroosh_menu/model/database/database_model/sale_items.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';

import 'orders.dart';

class ServerMember{
  var address,port,userId,userName,waiterId;
  ServerMember({this.address,this.port,this.userName,this.userId,this.waiterId});
  factory ServerMember.fromMap(Map<String, dynamic> json) => ServerMember(
    address: json["address"],
    port: json["port"],
    userId: json["user_id"],
    userName:  json["user_name"],
    waiterId:  json["waiter_id"],
  );

  Map<String, dynamic> toMap() {
    return {
      'address': address,
      'waiter_id': waiterId,
      "port": port,
      "user_name": userName,
      "user_id": userId,
    };
  }
}
class OrderData{
  Orders? orders;
  var userId,userName,waiterId;
  bool newOrder;
  OrderData({this.orders,this.newOrder=false,this.userName,this.userId,this.waiterId});
  factory OrderData.fromMap(Map<String, dynamic> json) => OrderData(
    newOrder: json["new_order"],
    orders: json["order"],
    userId: json["user_id"],
    waiterId:  json["waiter_id"],
    userName:  json["user_name"],
  );
  Map<String, dynamic> toMap() {
    return {
      'new_order': newOrder,
      "order": orders!.toServer(),
      "user_name": userName,
      "user_id": userId,
      'waiter_id': waiterId,
    };
  }
}

class OrderStatus{
  var orderId,orderStatus,serverOrderId,
      orderStatusType,userId,tableId;
  bool newOrder;
  OrderStatus({this.orderStatus,this.orderId,this.orderStatusType,
    this.userId,this.tableId,this.serverOrderId,this.newOrder=false});
  factory OrderStatus.fromMap(Map<String, dynamic> json) => OrderStatus(
    orderStatus: json["order_status"],
    tableId: json["table_id"],
    orderId: json["order_id"],
    orderStatusType: json["order_status_type"],
    serverOrderId: json["server_order_id"],
    userId: json["user_id"],
    newOrder: json["new_order"]??false,
  );
  Map<String, dynamic> toMap() {
    return {
      'order_id': orderId,
      "order_status": orderStatus,
      "order_status_type": orderStatusType,
      "table_id": tableId,
      "user_id": userId,
      "new_order": newOrder,
      "server_order_id": serverOrderId,
    };
  }
  Map<String, dynamic> toServerMap() {
    return {
      'order_id': orderId,
      "order_status": orderStatus,
      "table_id": tableId,
    };
  }
}
class OrderNotification{
  var orderId,orderStatus,
      orderStatusType,userId,tableId,date;
  bool see;
  OrderNotification({this.date,this.orderStatus,this.orderId,this.see=false,
    this.orderStatusType,this.userId,this.tableId});
  factory OrderNotification.fromMap(Map<String, dynamic> json) => OrderNotification(
    orderStatus: json["order_status"],
    tableId: json["table_id"],
    see: json["see"],
    orderId: json["order_id"],
    orderStatusType: json["order_status_type"],
    date: json["date"],
    userId: json["user_id"],
  );
  Map<String, dynamic> toMap() {
    return {
      'order_id': orderId,
      'date': date,
      "order_status": orderStatus,
      "see": see,
      "order_status_type": orderStatusType,
      "table_id": tableId,
      "user_id": userId,
    };
  }
}
class ServerData{
  List<ResturantTables>? tablesStatus;
  OrderStatus? orderStatus;
  List<OrderStatus>? orderStatusList;
  List<Sales>? salesList;
  List<SaleItems>? saleItemsList;
  var cashierName;
  ServerData({this.orderStatus,this.tablesStatus,this.saleItemsList,this.salesList,this.orderStatusList,this.cashierName});
  factory ServerData.fromMap(json) =>
      ServerData(
          tablesStatus: json['tables_status'] != null ?  List<ResturantTables>.from(
              json['tables_status'].map((x) => ResturantTables.fromMap(x))) : null,
        orderStatusList: json['all_orders_status'] != null ?  List<OrderStatus>.from(
            json['all_orders_status'].map((x) => OrderStatus.fromMap(x))) : null,
          orderStatus: json['order_status'] != null ? OrderStatus.fromMap(json['order_status']) : null,
          salesList: json['get_orders'] != null ?  List<Sales>.from(
              json['get_orders'].map((x) => Sales.fromMap(x))) : null,
          saleItemsList: json['get_order_items'] != null ?  List<SaleItems>.from(
              json['get_order_items'].map((x) => SaleItems.fromMap(x))) : null,

          cashierName:json['cashier_name']
      );
}
