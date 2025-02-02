class  PromoDetails{

  var id, offer_product,offer_product_code,promo_id,promo_type_id,itemDiscount;

  PromoDetails({this.id, this.offer_product, this.offer_product_code, this.promo_id,
      this.promo_type_id,this.itemDiscount});

  factory PromoDetails.fromMap(Map<String, dynamic> json) => PromoDetails(
      id: json["id"],
      offer_product: json["offer_product"],
      offer_product_code: json["offer_product_code"],
      promo_id: json["promo_id"],
      itemDiscount: json["itemDiscount"],
      promo_type_id: json["promo_type_id"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'offer_product': offer_product,
      'offer_product_code': offer_product_code.toString(),
      "promo_id": promo_id,
      "promo_type_id": promo_type_id
    };
  }
}
