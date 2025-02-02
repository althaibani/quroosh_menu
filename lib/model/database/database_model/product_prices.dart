class  ProductPrices{

  var id;
  var product_id;
  var product_unit_id;
  var price_group_id;
  var price;
  String? product_code;

  ProductPrices({this.id, this.product_id, this.product_unit_id,this.price_group_id,this.price,this.product_code});
  factory ProductPrices.fromMap(Map<String, dynamic> json) => ProductPrices(
      id: json["id"],
      product_id: json["product_id"],
      product_unit_id: json["product_unit_id"],
      price_group_id:  json["price_group_id"],
      price:  json["price"],
      product_code: json["product_code"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      "product_id": product_id,
      "product_unit_id": product_unit_id,
      "price_group_id": price_group_id,
      "price": price,
      "product_code": product_code
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      "product_id": product_id,
      "product_unit_id": product_unit_id,
      "price_group_id": price_group_id,
      "price": price,
      "product_code": product_code
    };
  }
}
