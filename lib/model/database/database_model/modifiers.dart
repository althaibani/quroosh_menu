class Modifier {
  var id;
  var name;
  var image;
  var price;
  var qun;

  Modifier({this.id, this.name, this.image,this.price,this.qun});

  factory Modifier.fromMap(Map<String, dynamic> map) {
    return Modifier(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      image: map['image'],
      qun: map['qun']??1,
    );
  }

  // تحويل الكائن إلى Map (لحفظه في قاعدة البيانات)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
    };
  }
  Map<String, dynamic> toCartMap() {
    print("$qun toCartMapqun");
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
      'qun': qun,
    };
  }
}

class CategoryModifier {
  var id;
  var categoryId;
  var modifierId;

  CategoryModifier({this.id, this.categoryId, this.modifierId});

  // إنشاء كائن من Map (من قاعدة البيانات)
  factory CategoryModifier.fromMap(Map<String, dynamic> map) {
    return CategoryModifier(
      id: map['id'],
      categoryId: map['category_id'],
      modifierId: map['modifier_id'],
    );
  }

  // تحويل الكائن إلى Map (لحفظه في قاعدة البيانات)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category_id': categoryId,
      'modifier_id': modifierId,
    };
  }
}
class SaleItemModifier {
  var id;
  var saleItemId;
  var modifierId;
  var quantity;
  var price;

  SaleItemModifier({
    this.id,
    this.saleItemId,
    this.modifierId,
    this.quantity,
    this.price,
  });

  factory SaleItemModifier.fromMap(Map<String, dynamic> map) {
    return SaleItemModifier(
      id: map['id'],
      saleItemId: map['sale_item_id'],
      modifierId: map['modifier_id'],
      quantity: map['quantity'],
      price: map['price'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'sale_item_id': saleItemId,
      'modifier_id': modifierId,
      'quantity': quantity,
      'price': price,
    };
  }
  Map<String, dynamic> toPostMap() {
    return {
      'modifier_id': modifierId,
      'quantity': quantity,
      'price': price,
    };
  }
}
