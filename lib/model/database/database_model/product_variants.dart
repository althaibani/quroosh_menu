class  ProductVariants{

  var id,product_id,name,cost,price,quantity,code;

  ProductVariants({this.id, this.name,this.product_id, this.cost,this.price, this.quantity,this.code});
  factory ProductVariants.fromMap(Map<String, dynamic> json) => ProductVariants(
    id: json["id"],
    name: json["name"],
    quantity: json["quantity"],
    cost: json["cost"],
    product_id: json["product_id"],
    price: json["price"],
    code: json["code"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      "quantity":quantity,
      "cost":cost,
     "product_id" :product_id,
      "price":price,
      "code":code.toString()
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      'name': name,
      "quantity":quantity,
      "cost":cost,
      "product_id" :product_id,
      "price":price,
      "code":code
    };
  }
}
