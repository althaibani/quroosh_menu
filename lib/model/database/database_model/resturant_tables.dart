class ResturantTables{
  var id;
  var code;
  var name;
  var dept;
  var isActive,table_icon,StatusId;
  ResturantTables({this.id, this.code, this.StatusId,this.name,this.dept,this.isActive,this.table_icon});
  factory ResturantTables.fromMap(Map<String, dynamic> json) => ResturantTables(
      id: json["id"],
      code: json["code"],
      StatusId: json["StatusId"],
      name: json["name"],
      dept: json["dept"],
      table_icon: json["table_icon"],
      isActive: json["isActive"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'name': name,
      "dept":dept,
      "table_icon":table_icon,
      "isActive": isActive
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      'code': code,
      'name': name,
      "dept":dept,
      "table_icon":table_icon,
      "isActive": isActive
    };
  }
}