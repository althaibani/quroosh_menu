import 'dart:convert';
import 'package:quroosh_menu/model/database/database_model/payment_type.dart';
import 'package:quroosh_menu/model/database/database_model/pos_settings.dart';
import 'package:quroosh_menu/model/database/database_model/price_groups.dart';
import 'package:quroosh_menu/model/database/database_model/product_prices.dart';
import 'package:quroosh_menu/model/database/database_model/product_variants.dart';
import 'package:quroosh_menu/model/database/database_model/products.dart';
import 'package:quroosh_menu/model/database/database_model/promo.dart';
import 'package:quroosh_menu/model/database/database_model/promo_details.dart';
import 'package:quroosh_menu/model/database/database_model/resturant_emp.dart';
import 'package:quroosh_menu/model/database/database_model/resturant_emp_types.dart';
import 'package:quroosh_menu/model/database/database_model/resturant_tables.dart';
import 'package:quroosh_menu/model/database/database_model/sales.dart';
import 'package:quroosh_menu/model/database/database_model/settings.dart';
import 'package:quroosh_menu/model/database/database_model/tax_rates.dart';
import 'package:quroosh_menu/model/database/database_model/units.dart';
import 'package:quroosh_menu/model/database/database_model/users.dart';
import 'package:quroosh_menu/model/database/database_model/variants.dart';
import 'package:quroosh_menu/model/database/database_model/warehouses.dart';
import 'package:quroosh_menu/model/database/database_model/warehouses_products.dart';

import 'categories.dart';
import 'combo_items.dart';
import 'companies.dart';
import 'coupons.dart';
import 'currencies.dart';
import 'customer_groups.dart';
import 'dept.dart';
import 'expense_categories.dart';
import 'gift_cards.dart';
import 'gl_payment_methods.dart';
import 'modifiers.dart';

class GetDataRequest {
  List<Categories>? categories;
  List<ResturantTables>? resturant_tables;
  List<Dept>? dept;
  List<ProductVariants>? product_variants;
  List<Variants>? variants;
  List<ResturantEmp>? resturant_emp;
  List<ResturantEmpTypes>? resturant_emp_types;
  List<ProductPrices>? product_prices;
  List<PriceGroups>? price_groups;
  List<Warehouses>? warehouses;
  List<ExpenseCategories>? expense_categories;
  List<Currencies>? currencies;
  List<Promo>? promo;
  List<PromoDetails>? promo_details;
  List<GiftCards>? giftcards;
  List<PaymentType>? payment_type;
  List<CustomerGroups>? customer_groups;
  List<Units>? units;
  List<GlPaymentMethods>? gl_payment_methods;
  List<PosSettings>? possettings;
  List<Settings>? settings;
  List<Companies>? companies;
  List<Users>? users;
  List<TaxRates>? taxrates;

  GetDataRequest({
      this.categories,
      this.resturant_tables,
      this.dept,
      this.product_variants,
      this.variants,
      this.resturant_emp,
      this.resturant_emp_types,
      this.product_prices,
      this.price_groups,
      this.warehouses,
      this.expense_categories,
      this.currencies,
      this.promo,
      this.promo_details,
      this.giftcards,
      this.payment_type,
      this.customer_groups,
      this.units,
      this.gl_payment_methods,
      this.possettings,
      this.settings,
      this.companies,
      this.users,
      this.taxrates,});

  factory GetDataRequest.fromJson(Map<String, dynamic> json) {
    return GetDataRequest(
      categories: json['categories'] != null &&
          json['categories'] is List &&
          json['categories'].isNotEmpty &&
          json['categories'][0] is Map<String, dynamic>
          ? List<Categories>.from(
          json['categories'].map((x) => Categories.fromMap(x)))
          : null,
      resturant_tables: json['resturant_tables'] != null &&
          json['resturant_tables'] is List &&
          json['resturant_tables'].isNotEmpty &&
          json['resturant_tables'][0] is Map<String, dynamic>
          ? List<ResturantTables>.from(
          json['resturant_tables'].map((x) => ResturantTables.fromMap(x)))
          : null,
      dept: json['dept'] != null &&
          json['dept'] is List &&
          json['dept'].isNotEmpty &&
          json['dept'][0] is Map<String, dynamic>
          ? List<Dept>.from(json['dept'].map((x) => Dept.fromMap(x)))
          : null,
      product_variants: json['product_variants'] != null &&
          json['product_variants'] is List &&
          json['product_variants'].isNotEmpty &&
          json['product_variants'][0] is Map<String, dynamic>
          ? List<ProductVariants>.from(
          json['product_variants'].map((x) => ProductVariants.fromMap(x)))
          : null,
      variants: json['variants'] != null &&
          json['variants'] is List &&
          json['variants'].isNotEmpty &&
          json['variants'][0] is Map<String, dynamic>
          ? List<Variants>.from(json['variants'].map((x) => Variants.fromMap(x)))
          : null,
      resturant_emp: json['resturant_emp'] != null &&
          json['resturant_emp'] is List &&
          json['resturant_emp'].isNotEmpty &&
          json['resturant_emp'][0] is Map<String, dynamic>
          ? List<ResturantEmp>.from(
          json['resturant_emp'].map((x) => ResturantEmp.fromMap(x)))
          : null,
      resturant_emp_types: json['resturant_emp_types'] != null &&
          json['resturant_emp_types'] is List &&
          json['resturant_emp_types'].isNotEmpty &&
          json['resturant_emp_types'][0] is Map<String, dynamic>
          ? List<ResturantEmpTypes>.from(
          json['resturant_emp_types'].map((x) => ResturantEmpTypes.fromMap(x)))
          : null,
      product_prices: json['product_prices'] != null &&
          json['product_prices'] is List &&
          json['product_prices'].isNotEmpty &&
          json['product_prices'][0] is Map<String, dynamic>
          ? List<ProductPrices>.from(
          json['product_prices'].map((x) => ProductPrices.fromMap(x)))
          : null,
      price_groups: json['price_groups'] != null &&
          json['price_groups'] is List &&
          json['price_groups'].isNotEmpty &&
          json['price_groups'][0] is Map<String, dynamic>
          ? List<PriceGroups>.from(
          json['price_groups'].map((x) => PriceGroups.fromMap(x)))
          : null,
      warehouses: json['warehouses'] != null
          ? List<Warehouses>.from(
          json['warehouses'].map((x) => Warehouses.fromMap(x)))
          : null,
      expense_categories: json['expense_categories'] != null &&
          json['expense_categories'] is List &&
          json['expense_categories'].isNotEmpty &&
          json['expense_categories'][0] is Map<String, dynamic>
          ? List<ExpenseCategories>.from(
          json['expense_categories'].map((x) => ExpenseCategories.fromMap(x)))
          : null,
      currencies: json['currencies'] != null &&
          json['currencies'] is List &&
          json['currencies'].isNotEmpty &&
          json['currencies'][0] is Map<String, dynamic>
          ? List<Currencies>.from(
          json['currencies'].map((x) => Currencies.fromMap(x)))
          : null,
      promo: json['promo'] != null &&
          json['promo'] is List &&
          json['promo'].isNotEmpty &&
          json['promo'][0] is Map<String, dynamic>
          ? List<Promo>.from(json['promo'].map((x) => Promo.fromMap(x)))
          : null,
      promo_details: json['promo_details'] != null &&
          json['promo_details'] is List &&
          json['promo_details'].isNotEmpty &&
          json['promo_details'][0] is Map<String, dynamic>
          ? List<PromoDetails>.from(
          json['promo_details'].map((x) => PromoDetails.fromMap(x)))
          : null,
      giftcards: json['giftcards'] != null &&
          json['giftcards'] is List &&
          json['giftcards'].isNotEmpty &&
          json['giftcards'][0] is Map<String, dynamic>
          ? List<GiftCards>.from(json['giftcards'].map((x) => GiftCards.fromMap(x)))
          : null,
      payment_type: json['payment_type'] != null &&
          json['payment_type'] is List &&
          json['payment_type'].isNotEmpty &&
          json['payment_type'][0] is Map<String, dynamic>
          ? List<PaymentType>.from(
          json['payment_type'].map((x) => PaymentType.fromMap(x)))
          : null,
      customer_groups: json['customer_groups'] != null &&
          json['customer_groups'] is List &&
          json['customer_groups'].isNotEmpty &&
          json['customer_groups'][0] is Map<String, dynamic>

          ? List<CustomerGroups>.from(
          json['customer_groups'].map((x) => CustomerGroups.fromMap(x)))
          : null,
      units: json['units'] != null &&
          json['units'] is List &&
          json['units'].isNotEmpty &&
          json['units'][0] is Map<String, dynamic>

          ? List<Units>.from(json['units'].map((x) => Units.fromMap(x)))
          : null,
      gl_payment_methods: json['gl_payment_methods'] != null &&
          json['gl_payment_methods'] is List &&
          json['gl_payment_methods'].isNotEmpty &&
          json['gl_payment_methods'][0] is Map<String, dynamic>
          ? List<GlPaymentMethods>.from(
          json['gl_payment_methods'].map((x) => GlPaymentMethods.fromMap(x)))
          : null,
      possettings: json['possettings'] != null &&
          json['possettings'] is List &&
          json['possettings'].isNotEmpty &&
          json['possettings'][0] is Map<String, dynamic>
          ? List<PosSettings>.from(json['possettings'].map((x) => PosSettings.fromMap(x)))
          : null,
      settings: json['settings'] != null &&
          json['settings'] is List &&
          json['settings'].isNotEmpty &&
          json['settings'][0] is Map<String, dynamic>
          ? List<Settings>.from(json['settings'].map((x) => Settings.fromMap(x)))
          : null,
      companies: json['companies'] != null &&
          json['companies'] is List &&
          json['companies'].isNotEmpty &&
          json['companies'][0] is Map<String, dynamic>
          ? List<Companies>.from(json['companies'].map((x) => Companies.fromMapOnline(x)))
          : null,
      users: json['users'] != null &&
          json['users'] is List &&
          json['users'].isNotEmpty &&
          json['users'][0] is Map<String, dynamic>
          ? List<Users>.from(json['users'].map((x) => Users.fromMap(x)))
          : null,
      taxrates: json['taxrates'] != null &&
          json['taxrates'] is List &&
          json['taxrates'].isNotEmpty &&
          json['taxrates'][0] is Map<String, dynamic>
          ? List<TaxRates>.from(json['taxrates'].map((x) =>TaxRates.fromMap(x)))
          : null,
    );
  }}
class GetDataProducts{
  GetProducts? getProducts;
  GetDataProducts({this.getProducts});
  factory GetDataProducts.fromJson(Map<String, dynamic> json) {
    return GetDataProducts(
     getProducts: GetProducts.fromJson(json)
    );
  }
}
class GetDataWarehousesProducts{
  GetWarehousesProducts? getWarehousesProducts;
  GetDataWarehousesProducts({this.getWarehousesProducts});
  factory GetDataWarehousesProducts.fromJson(Map<String, dynamic> json) {
    return GetDataWarehousesProducts(
        getWarehousesProducts: GetWarehousesProducts.fromJson(json)
    );
  }
}
class GetProducts{
  List<Products>? products;
  int? total;
  var start,limit;
  GetProducts({this.products,this.total,this.start,this.limit});
  factory GetProducts.fromJson(Map<String, dynamic> json) {
    return GetProducts(
        products: json['products'] != null &&
            json['products'] is List &&
            json['products'].isNotEmpty &&
            json['products'][0] is Map<String, dynamic>
            ? List<Products>.from(json['products'].map((x) => Products.fromMap(x,api: 1)))
            : null,
        total: int.parse(json['total']!= null?json['total'].toString():"0"),
        start: json['start'],
        limit: json['limit']
    );
  }
}
class GetDataSales{
  GetSales? getSales;
  GetDataSales({this.getSales});
  factory GetDataSales.fromJson(Map<String, dynamic> json) {
    return GetDataSales(
        getSales: GetSales.fromJson(json)
    );
  }
}
class GetSales{
  List<Sales>? sales;
  int? total;
  var start,limit;
  GetSales({this.sales,this.total,this.start,this.limit});
  factory GetSales.fromJson(Map<String, dynamic> json) {
    return GetSales(
        sales: json['data'] != null &&
            json['data'] is List &&
            json['data'].isNotEmpty &&
            json['data'][0] is Map<String, dynamic>
            ? List<Sales>.from(json['data'].map((x){
              return Sales.fromGetMap(x);
            }))
            : null,
        total: int.parse(json['total']!= null?json['total'].toString():"0"),
        start: json['start'],
        limit: json['limit']
    );
  }
}
class GetWarehousesProducts{
  List<WarehousesProducts>? warehousesProducts;
  int? total;
  var start,
      limit;
  GetWarehousesProducts({this.warehousesProducts,this.total,this.start,this.limit});
  factory GetWarehousesProducts.fromJson(Map<String, dynamic> json) {
    return GetWarehousesProducts(
        warehousesProducts: json['warehouses_products'] != null &&
            json['warehouses_products'] is List &&
            json['warehouses_products'].isNotEmpty &&
            json['warehouses_products'][0] is Map<String, dynamic>
            ? List<WarehousesProducts>.from(json['warehouses_products'].map((x) => WarehousesProducts.fromMap(x)))
            : null,
        total: int.parse(json['total']!= null?json['total'].toString():"0"),
        start: json['start'],
        limit: json['limit']
    );
  }
}
class GetUsers{
  List<Users>? users;
  GetUsers({this.users});
  factory GetUsers.fromJson(Map<String, dynamic> json) {
    return GetUsers(
      users: json['data'] != null &&
          json['data'] is List &&
          json['data'].isNotEmpty &&
          json['data'][0] is Map<String, dynamic>
          ? List<Users>.from(json['data'].map((x) => Users.fromMap(x)))
          : null,
    );
  }

}
class GetUnits{
  List<Units>? units;
  GetUnits({this.units});
  factory GetUnits.fromJson(Map<String, dynamic> json) {
    return GetUnits(
      units: json['data'] != null &&
          json['data'] is List &&
          json['data'].isNotEmpty &&
          json['data'][0] is Map<String, dynamic>
          ? List<Units>.from(json['data'].map((x) => Units.fromMap(x)))
          : null,
    );
  }
}
class GetPromo{
  List<Promo>? promo;
  List<PromoDetails>? promo_details;
  GetPromo({this.promo,this.promo_details});
  GetPromo.fromJson(json) {
    promo = <Promo>[];
    promo_details = <PromoDetails>[];
    if(json['data'] != null &&
        json['data'] is List &&
        json['data'].isNotEmpty &&
        json['data'][0] is Map<String, dynamic>){
    for (var item in json["data"]) {
      promo!.add(Promo.fromMap(item));
      if(item["promo_details"]!=null){
        for (var items in item["promo_details"]) {
            promo_details!.add(PromoDetails.fromMap(items));
          }
    }}
  }
}
}
class GetWarehouses{
  List<Warehouses>? warehouses;
  GetWarehouses({this.warehouses});
  factory GetWarehouses.fromJson(Map<String, dynamic> json) {
    return GetWarehouses(
      warehouses: json['data'] != null &&
          json['data'] is List &&
          json['data'].isNotEmpty &&
          json['data'][0] is Map<String, dynamic>
          ? List<Warehouses>.from(json['data'].map((x) => Warehouses.fromMap(x)))
          : null,
    );
  }
}
class GetExpenseCategories{
  List<ExpenseCategories>? expenseCategories;
  GetExpenseCategories({this.expenseCategories});
  factory GetExpenseCategories.fromJson(Map<String, dynamic> json) {
    return GetExpenseCategories(
      expenseCategories: json['data'] != null &&
          json['data'] is List &&
          json['data'].isNotEmpty &&
          json['data'][0] is Map<String, dynamic>
          ? List<ExpenseCategories>.from(json['data'].map((x) => ExpenseCategories.fromMap(x)))
          : null,
    );
  }
}
class GetCurrencies{
  List<Currencies>? currencies;
  GetCurrencies({this.currencies});
  factory GetCurrencies.fromJson(Map<String, dynamic> json) {
    return GetCurrencies(
      currencies: json['data'] != null &&
          json['data'] is List &&
          json['data'].isNotEmpty &&
          json['data'][0] is Map<String, dynamic>
          ? List<Currencies>.from(json['data'].map((x) => Currencies.fromMap(x)))
          : null,
    );
  }
}
class GetCustomerGroups{
  List<CustomerGroups>? customerGroups;
  GetCustomerGroups({this.customerGroups});
  factory GetCustomerGroups.fromJson(Map<String, dynamic> json) {
    return GetCustomerGroups(
      customerGroups: json['data'] != null &&
          json['data'] is List &&
          json['data'].isNotEmpty &&
          json['data'][0] is Map<String, dynamic>
          ? List<CustomerGroups>.from(json['data'].map((x) => CustomerGroups.fromMap(x)))
          : null,
    );
  }
}
class GetCompanies{
  List<Companies>? companies;
  GetCompanies({this.companies});
  factory GetCompanies.fromJson(Map<String, dynamic> json) {
    return GetCompanies(
      companies: json['data'] != null &&
          json['data'] is List &&
          json['data'].isNotEmpty &&
          json['data'][0] is Map<String, dynamic>
          ? List<Companies>.from(json['data'].map((x) => Companies.fromMapOnline(x)))
          : null,
    );
  }
}
class GetCategories{
  List<Categories>? categories;
  GetCategories({this.categories});
  factory GetCategories.fromJson(Map<String, dynamic> json) {
    return GetCategories(
      categories: json['data'] != null &&
          json['data'] is List &&
          json['data'].isNotEmpty &&
          json['data'][0] is Map<String, dynamic>
          ? List<Categories>.from(json['data'].map((x) => Categories.fromUpMap(x)))
          : null,
    );
  }
}
class GetCoupons{
  List<Coupons>? coupons;
  GetCoupons({this.coupons});
  factory GetCoupons.fromJson(Map<String, dynamic> json) {
    return GetCoupons(
      coupons: json['coupons'] != null &&
          json['coupons'] is List &&
          json['coupons'].isNotEmpty &&
          json['coupons'][0] is Map<String, dynamic>
          ? List<Coupons>.from(json['coupons'].map((x) => Coupons.fromJson(x)))
          : null,
    );
  }
}

class GetModifiers{
  List<Modifier>? modifier;
  List<CategoryModifier>? categoryModifier;
  int? total;
  var start,limit;
  GetModifiers({this.modifier,this.categoryModifier,this.total,this.start,this.limit});
  factory GetModifiers.fromJson(Map<String, dynamic> json) {
    print("$json json");
    return GetModifiers(
        modifier: json['modifiers'] != null
            ? List<Modifier>.from(json['modifiers'].map((x){
          return Modifier.fromMap(x);
        }))
            : null,
        categoryModifier: json['category_modifiers'] != null
            ? List<CategoryModifier>.from(json['category_modifiers'].map((x){
          return CategoryModifier.fromMap(x);
        }))
            : null,
        total: int.parse(json['total']!= null?json['total'].toString():"0"),
        start: json['start'],
        limit: json['limit']
    );
  }
}
class GetComboItems{
  List<ComboItem>? comboItem;
  int? total;
  var start,limit;
  GetComboItems({this.comboItem,this.total,this.start,this.limit});
  factory GetComboItems.fromJson(Map<String, dynamic> json) {
    return GetComboItems(
        comboItem: json['data'] != null &&
            json['data'] is List &&
            json['data'].isNotEmpty &&
            json['data'][0] is Map<String, dynamic>
            ? List<ComboItem>.from(json['data'].map((x){
          return ComboItem.fromMap(x);
        }))
            : null,
        total: int.parse(json['total']!= null?json['total'].toString():"0"),
        start: json['start'],
        limit: json['limit']
    );
  }
}
