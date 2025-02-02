class  Units{
  var id;
  String? code;
  var base_unit,groupPrice;
  String? operator,name;
  String? unit_value;
  String? operation_value;

  Units({this.id, this.code,this.name, this.base_unit,this.operator,this.unit_value,this.operation_value});
  factory Units.fromMap(Map<String, dynamic> json) => Units(
      id: json["id"],
      code: json["code"],
      name:json["name"],
      base_unit:json["base_unit"],
      operator: json["operator"],
      unit_value: json["unit_value"],
      operation_value: json["operation_value"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      "code": code,
      "name":name,
      "base_unit": base_unit,
      "operator": operator,
      "unit_value": unit_value,
      "operation_value": operation_value
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      "code": code,
      "name":name,
      "base_unit": base_unit,
      "operator": operator,
      "unit_value": unit_value,
      "operation_value": operation_value
    };
  }
}
