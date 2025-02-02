class  WarehousesProducts {
  var id, product_id, warehouse_id;
  String? rack, warehouse_code, code;
  var quantity, avg_cost;

  WarehousesProducts({this.id, this.product_id, this.warehouse_id, this.rack,
    this.warehouse_code, this.code, this.quantity, this.avg_cost});
  factory WarehousesProducts.fromMap(Map<String, dynamic> json) =>
      WarehousesProducts(
          id: json["id"],
          product_id: json["product_id"],
          warehouse_id: json["warehouse_id"],
          rack: json["rack"],
          warehouse_code: json["warehouse_code"],
          code: json["code"],
          quantity: json["quantity"],
          avg_cost: json["avg_cost"]
      );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_id': product_id,
      'warehouse_id': warehouse_id,
      "rack": rack,
      "code": code,
      "warehouse_code": warehouse_code,
      "quantity": quantity,
      "avg_cost": avg_cost
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      'product_id': product_id,
      'warehouse_id': warehouse_id,
      "rack": rack,
      "code": code,
      "warehouse_code": warehouse_code,
      "quantity": quantity,
      "avg_cost": avg_cost
    };
  }
}