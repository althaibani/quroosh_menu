import 'dart:convert';
import 'dart:developer';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:mysql_client/mysql_client.dart';
import 'database_model/dept.dart';
import 'database_model/resturant_tables.dart';
import 'database_model/sale_items.dart';
import 'database_model/sales.dart';


class SqlServerDatabaseHelper {
  late MySQLConnection sqlConnection;
  SqlServerDatabaseHelper2(){
//    sqlConnection.connect();
  }

  Future<List<Sales>> retrieveSalesFromDb(query) async {
    List<Sales> salesList=[];
    var result = await sqlConnection.execute(query);
    for(var item in result.rows){
      salesList.add(Sales.fromMap(item.assoc()));
    }
    return salesList;
  }
  Future<List<SaleItems>> retrieveSaleItemsFromDb(query) async {
    List<SaleItems> saleItemsList=[];
    var result = await sqlConnection.execute(query);
    for(var item in result.rows){
      saleItemsList.add(SaleItems.fromMap(item.assoc()));
    }
    return saleItemsList;
  }
  Future<List<ResturantTables>> retrieveResturantTablesFromDb(query) async {
    List<ResturantTables> resturantTablesList=[];
    var result = await sqlConnection.execute(query);
    for(var item in result.rows){
      resturantTablesList.add(ResturantTables.fromMap(item.assoc()));
    }
    return resturantTablesList;
  }
  Future<List<Dept>> retrieveDeptFromDb(query) async {
    List<Dept> deptList=[];
    var result = await sqlConnection.execute(query);
    for(var item in result.rows){
      deptList.add(Dept.fromMap(item.assoc()));
    }
    return deptList;
  }

  Future insertToOrderItemsDB(List<SaleItems> orderItemList) async {
    for(var orderItem in orderItemList){
      List<String> keys = [];
      List<dynamic> values = [];
      orderItem.toSqlMap().forEach((key, value) {
        keys.add(key);
        values.add(value);
      });
      var sql="INSERT INTO sma_order_items (${keys.join(', ')}) VALUES (${values.map((v) => "${v!=null?"'$v'":v}").join(', ')});";
      log(sql);
      var result= await sqlConnection.execute(sql);
      print("$result result");
    }
  }

  Future<String> insertToOrdersDB(Sales order) async {
    List<String> keys = [];
    List<dynamic> values = [];
    order.toSqlMap().forEach((key, value) {
      keys.add(key);
      values.add(value);
    });
    var sql="INSERT INTO sma_orders (${keys.join(', ')}) VALUES (${values.map((v) => "${v!=null?"'$v'":v}").join(', ')});";
    log(sql);
    var result= await sqlConnection.execute(sql);
    print("$result result");
    return result.rows.first.assoc().toString();
  }
  Future<String> updateToOrdersDB(Sales order) async {
    var sql="UPDATE sma_orders SET reference_no = '${order.reference_no}'   WHERE id=${order.id};";
    log(sql);
    var result= await sqlConnection.execute(sql);
    print("$result result");
    return result.rows.first.assoc().toString();
  }
  Future<String> updateAllToOrdersDB(Sales order) async {
    List<String> keys = [];
    List<dynamic> values = [];
    order.toUpdateSqlMap().forEach((key, value) {
      keys.add(key);
      values.add(value == 'null' ? null : value); // Handle null values
    });
    var sql = "UPDATE sma_orders SET ";
    for (int i = 0; i < keys.length; i++) {
      if (values[i] != null) {
        sql += "${keys[i]} = ${values[i] is String ? "'${values[i]}'" : values[i]}, ";
      }
    }
    sql = sql.substring(0, sql.length - 2);
    sql += " WHERE id=${order.id};";
    log(sql);

    try {
      var result= await sqlConnection.execute(sql);
      print("$result result");
      return result.rows.first.assoc().toString();
    } catch (error) {
      print("Error updating order: $error");
      return "Error"; // Or a more specific error message
    }
  }
  Future updateOrderItemsDB(List<SaleItems> orderItemList) async {
    for(var orderItem in orderItemList){
      List<String> keys = [];
      List<dynamic> values = [];
      if(orderItem.id!=null) {
        orderItem.toUpdateSqlMap().forEach((key, value) {
          keys.add(key);
          values.add(value == 'null' ? null : value); // Handle null values
        });
        var sql = "UPDATE sma_order_items SET ";
        for (int i = 0; i < keys.length; i++) {
          if (values[i] != null) {
            sql += "${keys[i]} = ${values[i] is String
                ? "'${values[i]}'"
                : values[i]}, ";
          }
        }
        sql = sql.substring(0, sql.length - 2);
        sql += " WHERE id=${orderItem.id};";
        log(sql);
        var result= await sqlConnection.execute(sql);
        print("$result result");
      }else{
        orderItem.toSqlMap().forEach((key, value) {
          keys.add(key);
          values.add(value);
        });
        var sql="INSERT INTO sma_order_items (${keys.join(', ')}) VALUES (${values.map((v) => "${v!=null?"'$v'":v}").join(', ')});";
        log(sql);
        var result= await sqlConnection.execute(sql);
        print("$result result");
      }
    }
  }

  Future deleteOrderItemsDB(List orderItemList) async {
    for(var orderItem in orderItemList){
      var sql = "delete from sma_order_items  WHERE id=$orderItem;";
      log(sql);
      var result= await sqlConnection.execute(sql);
      print("$result result");
    }
  }

  Future<String> updateTable(sql) async {
    var result= await sqlConnection.execute(sql);
    print("$result result");
    return result.rows.first.assoc().toString();
  }
}