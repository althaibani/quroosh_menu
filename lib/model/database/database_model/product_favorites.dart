class ProductFavorites{
  var id,product_id,product_name,user_id;

  ProductFavorites({this.id, this.user_id, this.product_id,this.product_name});
  factory ProductFavorites.fromMap(Map<String, dynamic> json) => ProductFavorites(
      id: json["id"],
      user_id: json["user_id"],
      product_id: json["product_id"],
      product_name: json["product_name"],
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': user_id,
      'product_id': product_id,
      "product_name":product_name,
    };
  }
}