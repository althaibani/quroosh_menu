class  Variants{

  var id;
  String? name;

  Variants({this.id, this.name});
  factory Variants.fromMap(Map<String, dynamic> json) => Variants(
    id: json["id"],
    name: json["name"],

  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      'name': name,
    };
  }
}

