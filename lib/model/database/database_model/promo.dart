import 'package:easy_localization/easy_localization.dart';

class  Promo{

  var id, promo_type_id, promo_name, warehouse_id, offer_category, offer_product, offer_product_code, free_product, free_product_code,
  gift_category, gift_product, fixed_off,percentage_off, sel_option, cashback, cart_min_value, daily_start_time, daily_end_time,
  buy_quantity, get_quantity, promo_image,status,start_date,end_date,created_date,revised_date,offer_product_details;


  Promo({
      this.id,
    this.fixed_off,
    this.promo_type_id,
      this.promo_name,
      this.warehouse_id,
      this.offer_category,
      this.offer_product,
      this.offer_product_code,
      this.free_product,
      this.free_product_code,
      this.gift_category,
      this.gift_product,
      this.percentage_off,
      this.sel_option,
      this.cashback,
      this.cart_min_value,
      this.daily_start_time,
      this.daily_end_time,
      this.buy_quantity,
      this.get_quantity,
      this.promo_image,
      this.status,
      this.start_date,
    this.offer_product_details,
    this.end_date,
      this.created_date,
      this.revised_date});

  factory Promo.fromMap(Map<String, dynamic> json) => Promo(
      id: json["id"],
    promo_type_id: json["promo_type_id"],
      fixed_off: json["fixed_off"],
      offer_product_details: json["offer_product_details"],
      promo_name: json["promo_name"],
    warehouse_id: json["warehouse_id"],
    offer_category: json["offer_category"],
    offer_product: json["offer_product"]==null||json["offer_product"]=="null"?"":json["offer_product"],
    offer_product_code: json["offer_product_code"]??"",
    free_product: json["free_product"]??"",
    free_product_code: json["free_product_code"],
    gift_category:json["gift_category"]??"",
    gift_product:json["gift_product"]??"",
    percentage_off: json["percentage_off"]??"",
    sel_option: json["sel_option"]??"",
    cashback: json["cashback"]??"",
    cart_min_value: json["cart_min_value"]??"",
    daily_start_time: json["daily_start_time"]??"",
    daily_end_time: json["daily_end_time"]??"",
    buy_quantity: json["buy_quantity"]??"",
    get_quantity: json["get_quantity"]??"",
    promo_image:json["promo_image"]??"",
    status:json["status"]??"",
    start_date: json["start_date"]!=null?DateFormat("yyyy-MM-dd",'en').format(DateTime.parse(json["start_date"].toString())):"",
    end_date: json["end_date"]!=null?DateFormat("yyyy-MM-dd",'en').format(DateTime.parse(json["end_date"].toString())):"",
    created_date: json["created_date"]??"",
    revised_date: json["revised_date"]??""
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'revised_date': revised_date,
      'created_date': created_date,
      "end_date": end_date,
      "start_date": start_date,
      "status": status,
      "promo_image":promo_image,
      "get_quantity":get_quantity,
      "buy_quantity": buy_quantity,
      "daily_end_time":daily_end_time,
      "daily_start_time":daily_start_time,
      'cart_min_value': cart_min_value,
      'cashback': cashback,
      "sel_option": sel_option,
      "percentage_off": percentage_off,
      "offer_product_details": offer_product_details,
      "gift_product": gift_product,
      "gift_category":gift_category,
      "free_product_code":free_product_code,
      "free_product": free_product,
      "offer_product_code":offer_product_code,
      "fixed_off":fixed_off,
      "offer_product":offer_product,
      'offer_category': offer_category,
      'warehouse_id': warehouse_id,
      "promo_name": promo_name,
      "promo_type_id": promo_type_id
    };
  }
}
