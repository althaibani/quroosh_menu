class  DropDownModel {

  var id,
      name;
  DropDownModel({this.id,this.name});
  factory DropDownModel.fromMap(Map<String, dynamic> json) => DropDownModel(
      id: json["id"],
      name: json["name"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name
    };
  }
}
class  DropDownModel2 {

  var id, name,Ename;
  DropDownModel2({this.id,this.name,this.Ename});
  factory DropDownModel2.fromMap(Map<String, dynamic> json) => DropDownModel2(
      id: json["id"],
      name: json["name"],
      Ename: json["Ename"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'Ename': Ename
    };
  }
}
