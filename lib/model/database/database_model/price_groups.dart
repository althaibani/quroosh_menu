class  PriceGroups{

  var id;
  String? name;

  PriceGroups({this.id, this.name});
  factory PriceGroups.fromMap(Map<String, dynamic> json) => PriceGroups(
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
