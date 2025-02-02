
class  CustomerGroups{

  var id;
  String? name;
  var percent;

  CustomerGroups({this.id, this.name,this.percent});
  factory CustomerGroups.fromMap(Map<String, dynamic> json) => CustomerGroups(
    id: json["id"],
    name: json["name"],
      percent: json["percent"]

  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'percent': percent

    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      'name': name,
      'percent': percent

    };
  }
}
