import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:mysql_client/mysql_client.dart';
import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:mssql_connection/mssql_connection.dart';
import 'database_model/dept.dart';
import 'database_model/resturant_tables.dart';
import 'database_model/sale_items.dart';
import 'database_model/sales.dart';


class SqlServerDatabaseHelper {
  final sqlConnection = MssqlConnection.getInstance();
  final mySQLConnection= MySQLConnection;
  static MySQLConnection? _mySQLConnection;

  Future<MySQLConnection> get database async {
    _mySQLConnection!.connect();
    print("${_mySQLConnection!.connected} _database.isOpen");
    return _mySQLConnection!;
  }
  Future<List<Sales>> retrieveSalesFromDb(query) async {
    var result ;
    if(!Platform.isAndroid){
      result= await sqlConnection.getData(query);
    }else{
      MySQLConnection db=await database;
      IResultSet results=await db.execute(query);
      result=results.rows;
      print("${results.rows} results.rows");
    }
    var tableMap = await jsonDecode(result);
    return List.generate(tableMap.length, (index) {
      log("${tableMap[index].toString()} tableMap[index].toString()");
      return Sales(
          id: tableMap[index]["id"],
          orderid: tableMap[index]["orderid"],
          date: tableMap[index]["date"],
          reference_no: tableMap[index]["reference_no"],
          couponCode: tableMap[index]["coupon_code"],
          customer_id: tableMap[index]["customer_id"],
          customer:tableMap[index]["customer"],
          salesDiscount: true,
          waiter_id: tableMap[index]['waiter_id'],
          salesman_id: tableMap[index]['salesman_id'],
          biller_id: tableMap[index]["biller_id"],
          //salesDiscount: tableMap[index]["salesDiscount"]??true,
          biller: tableMap[index]["biller"],
          warehouse_id: tableMap[index]["warehouse_id"],
          note: tableMap[index]["note"],
          staff_note: tableMap[index]["staff_note"],
          total: tableMap[index]["total"],
          product_discount: tableMap[index]["product_discount"],
          order_discount_id: tableMap[index]["order_discount_id"],
          total_discount: tableMap[index]["total_discount"],
          sent: tableMap[index]["sent"],
          accepted: tableMap[index]["accepted"],
          order_discount: tableMap[index]["order_discount"],
          product_tax: tableMap[index]["product_tax"],
          order_tax_id: tableMap[index]["order_tax_id"],
          order_tax: tableMap[index]["order_tax"],
          total_tax: tableMap[index]["total_tax"],
          shipping: tableMap[index]["shipping"],
          grand_total: tableMap[index]["grand_total"],
          table_name: tableMap[index]["table_name"],
          sale_status: tableMap[index]["sale_status"],
          payment_status: tableMap[index]["payment_status"],
          payment_term: tableMap[index]["payment_term"],
          due_date: tableMap[index]["due_date"],
          created_by: tableMap[index]["created_by"],
          updated_by: tableMap[index]["updated_by"],
          updated_at: tableMap[index]["updated_at"],
          total_items: tableMap[index]["total_items"],
          pos: tableMap[index]["pos"],
          paid: tableMap[index]["paid"],
          return_id: tableMap[index]["return_id"],
          surcharge: tableMap[index]["surcharge"],
          attachment: tableMap[index]["attachment"],
          return_sale_ref: tableMap[index]["return_sale_ref"],
          sale_id: tableMap[index]["sale_id"],
          return_sale_total: tableMap[index]["return_sale_total"],
          rounding: tableMap[index]["rounding"],
          suspend_note: tableMap[index]["suspend_note"],
          api: tableMap[index]["api"],
          shop: tableMap[index]["shop"],
          address_id: tableMap[index]["address_id"],
          reserve_id: tableMap[index]["reserve_id"],
          hash: tableMap[index]["hash"],
          manual_payment: tableMap[index]["manual_payment"],
          cgst: tableMap[index]["cgst"],
          sgst: tableMap[index]["sgst"],
          igst: tableMap[index]["igst"],
          payment_method: tableMap[index]["payment_method"],
          table_id: tableMap[index]["table_id"],
          emp_id: tableMap[index]["emp_id"],
          order_type: tableMap[index]["order_type"],
          online_id: tableMap[index]["online_id"],
          warehouse_code: tableMap[index]["warehouse_code"],
          dept: tableMap[index]["dept"],
          table_no: tableMap[index]["table_no"],
          emp_type: tableMap[index]["emp_type"],
          plate_no: tableMap[index]["plate_no"],
          updated: tableMap[index]["updated"],
          exit_date: tableMap[index]["exit_date"],
          actual_paid: tableMap[index]["actual_paid"],
          remain: tableMap[index]["remain"],
          credit: tableMap[index]["credit"],
          pos_register_number: tableMap[index]["pos_register_number"],
          print_count: tableMap[index]["print_count"]
      );
    });
  }
  Future<List<SaleItems>> retrieveSaleItemsFromDb(query) async {
    var result = await sqlConnection.getData(query);
    var tableMap = await jsonDecode(result);
    return List.generate(tableMap.length, (index) {
      print("${tableMap[index]} tableMap[index].");
      return SaleItems(
          id: tableMap[index]["id"],
          sale_id: tableMap[index]["sale_id"],
          product_code: tableMap[index]["product_code"],
          isTobacco: tableMap[index]["isTobacco"],
          product_id: tableMap[index]["product_id"],
          product_type: tableMap[index]["product_type"],
          product_name:tableMap[index]["product_name"],
          option_id: tableMap[index]["option_id"],
          net_unit_price: tableMap[index]["net_unit_price"],
          unit_price: tableMap[index]["unit_price"],
          quantity: tableMap[index]["quantity"],
          item_tax: tableMap[index]["item_tax"],
          warehouse_id: tableMap[index]["warehouse_id"],
          tax_rate_id: tableMap[index]["tax_rate_id"],
          tax: tableMap[index]["tax"],
          discount: tableMap[index]["discount"],
          item_discount: tableMap[index]["item_discount"],
          subtotal: tableMap[index]["subtotal"],
          serial_no: tableMap[index]["serial_no"],
          real_unit_price: tableMap[index]["real_unit_price"],
          sale_item_id: tableMap[index]["sale_item_id"],
          product_unit_id: tableMap[index]["product_unit_id"],
          unit_quantity: tableMap[index]["unit_quantity"],
          product_unit_code: tableMap[index]["product_unit_code"],
          comment: tableMap[index]["comment"],
          gst: tableMap[index]["gst"],
          cgst: tableMap[index]["cgst"],
          sgst: tableMap[index]["sgst"],
          igst: tableMap[index]["igst"],
          warehouse_code: tableMap[index]["warehouse_code"],
          tempPRoductCode: tableMap[index]["tempPRoductCode"],
          promo_free: tableMap[index]["promo_free"],
          category_name: tableMap[index]["category_name"],
        new_order_item: tableMap[index]["new_order_item"],

      );
    });
  }
  Future<List<ResturantTables>> retrieveResturantTablesFromDb(query) async {
    var result = await sqlConnection.getData(query);
    var tableMap = await jsonDecode(result);
    return List.generate(tableMap.length, (index) {
      return ResturantTables(id: tableMap[index]['id'],
          name: tableMap[index]['name'],
          code: tableMap[index]['code'],
          StatusId: tableMap[index]['StatusId'],
          isActive: tableMap[index]['isActive'],
          table_icon: tableMap[index]['table_icon'],
          dept: tableMap[index]['dept']);
    });
  }
  Future<List<Dept>> retrieveDeptFromDb(query) async {
    var result = await sqlConnection.getData(query);
    var taskMap = await jsonDecode(result);
    return List.generate(taskMap.length, (index) {
      return Dept(id: taskMap[index]['id'], name: taskMap[index]['name'],
          code: taskMap[index]['code'],parent: taskMap[index]['parent'],desc: taskMap[index]['desc']
          , decative_date: taskMap[index]['decative_date'] , creation_date: taskMap[index]['creation_date']
          , deactiveby: taskMap[index]['deactiveby']
          , createdby: taskMap[index]['createdby']
          , isActive: taskMap[index]['isActive']
          , location: taskMap[index]['location']);
    });
  }

  Future insertToOrderItemsDB(List<SaleItems> orderItemList) async {
    for(var orderItem in orderItemList){
      List<String> keys = [];
      List<dynamic> values = [];
      orderItem.toSqlMap().forEach((key, value) {
        keys.add(key);
        if (key == "product_name") {
          values.add("N'$value'"); // إضافة N' قبل القيم النصية
        } else {
          values.add(value);
        }
      });
      var sql = "INSERT INTO sma_order_items (${keys.join(', ')}) VALUES (${values.map((v) => v != null ? (v is String && !v.startsWith("N'") ? "'$v'" : v) : "NULL").join(', ')});";
//      var sql="INSERT INTO sma_order_items (${keys.join(', ')}) VALUES (${values.map((v) => "${v!=null?"'$v'":v}").join(', ')});";
      log(sql);
      String result= await sqlConnection.writeData(sql);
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
    String result= await sqlConnection.writeData(sql);
    print("$result result");
          return result;
  }
  Future<String> updateToOrdersDB(Sales order) async {
    var sql="UPDATE sma_orders SET reference_no = '${order.reference_no}'   WHERE id=${order.id};";
    log(sql);
    String result= await sqlConnection.writeData(sql);
    print("$result result");
    return result;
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
      String result = await sqlConnection.writeData(sql);
      print("$result result");
      return result;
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
        String result = await sqlConnection.writeData(sql);
        print("$result result");
      }else{
        orderItem.toSqlMap().forEach((key, value) {
          keys.add(key);
          if (key == "product_name") {
            values.add("N'$value'"); // إضافة N' قبل القيم النصية
          } else {
            values.add(value);
          }
        });
//        var sql="INSERT INTO sma_order_items (${keys.join(', ')}) VALUES (${values.map((v) => "${v!=null?"'$v'":v}").join(', ')});";
        var sql = "INSERT INTO sma_order_items (${keys.join(', ')}) VALUES (${values.map((v) => v != null ? (v is String && !v.startsWith("N'") ? "'$v'" : v) : "NULL").join(', ')});";
        log(sql);
        String result= await sqlConnection.writeData(sql);
        print("$result result");
      }
    }
  }

  Future deleteOrderItemsDB(List orderItemList) async {
    for(var orderItem in orderItemList){
      var sql = "delete from sma_order_items  WHERE id=$orderItem;";
      log(sql);
      String result= await sqlConnection.writeData(sql);
      print("$result result");
    }
  }

  Future<String> updateTable(sql) async {
    String result= await sqlConnection.writeData(sql);
    print("$result result");
    return result;
  }
}