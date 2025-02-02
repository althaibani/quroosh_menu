class  ExpenseCategories{

  var id;
  String? code;
  String? name;
  ExpenseCategories({this.id,this.code, this.name});
  factory ExpenseCategories.fromMap(Map<String, dynamic> json) => ExpenseCategories(
    id:json["id"],
    code: json["code"],
    name: json["name"],
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      "code":code,
      'name': name,
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      "code":code,
      'name': name,
    };
  }
}
