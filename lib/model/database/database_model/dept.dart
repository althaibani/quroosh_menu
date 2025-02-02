class  Dept{

  var id;
  String? code;
  String? name;
  var parent;
  String? desc;
  var location;
  var isActive;
  var createdby;
  var creation_date;
  var deactiveby;
  var decative_date;


  Dept({this.id, this.code, this.name,this.parent,this.desc,this.location,this.isActive,this.createdby,this.creation_date,this.deactiveby,this.decative_date});
  factory Dept.fromMap(Map<String, dynamic> json) => Dept(
      id: json["id"],
      code: json["code"],
      name: json["name"],
      parent: json["parent"],
      desc: json["desc"],
      location: json["location"],
      isActive: json["isActive"],
      createdby: json["createdby"],
      creation_date: json["creation_date"],
      deactiveby:json["deactiveby"],
      decative_date:json["decative_date"]

  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'name': name,
      "parent": parent,
      "desc": desc,
      "location": location,
      "isActive": isActive,
      "createdby":createdby,
      "creation_date":creation_date,
      "deactiveby": deactiveby,
      "decative_date":decative_date
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      'id': id,
      'code': code,
      'name': name,
      "parent": parent,
      "desc": desc,
      "location": location,
      "isActive": isActive,
      "createdby":createdby,
      "creation_date":creation_date,
      "deactiveby": deactiveby,
      "decative_date":decative_date
    };
  }
}
