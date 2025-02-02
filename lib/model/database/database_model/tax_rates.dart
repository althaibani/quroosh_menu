class  TaxRates {
  var id, category_id, tax_default, tax_active;
  String? name, code, type;
  var rate;


  TaxRates(
      {this.id,
      this.category_id,
      this.tax_default,
      this.tax_active,
      this.name,
      this.code,
      this.type,
      this.rate});

  factory TaxRates.fromMap(Map<String, dynamic> json) => TaxRates(
      id: json["id"],
      category_id: json["category_id"],
      tax_default:json["tax_default"],
      tax_active: json["tax_active"],
      name: json["name"],
      code: json["code"],
      type: json["type"],
      rate: json["rate"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category_id':category_id,
      'tax_default': tax_default,
      "tax_active":tax_active,
      "code": code,
      "name":name,
      "type": type,
      "rate":rate
    };
  }
}