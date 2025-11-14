class ComboItem {
   var id,itemCode,itemId,productId,quantity,quantityBalance,unitPrice,type,warehouseId,api;

   ComboItem({
    this.id,
    this.itemCode,
    this.itemId,
    this.productId,
    this.quantity,
    this.quantityBalance,
    this.unitPrice,
    this.type,
    this.warehouseId,
    this.api,
  });

  factory ComboItem.fromMap(Map<String, dynamic> map) {
    return ComboItem(
      id: map['id'] ,
      itemCode: map['item_code'],
      itemId: map['item_id'] ,
      productId: map['product_id'],
      quantity: map['quantity'],
      quantityBalance: map['quantity_balance'],
      unitPrice: map['unit_price'],
      type: map['type'],
      warehouseId: map['warehouse_id'],
      api: map['api'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'item_code': itemCode,
      'item_id': itemId,
      'product_id': productId,
      'quantity': quantity,
      'quantity_balance': quantityBalance,
      'unit_price': unitPrice,
      'type': type,
      'warehouse_id': warehouseId,
      'api': api,
    };
  }
}
