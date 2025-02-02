class  ResturantEmp{

  var id;
  String? code;
  String?  name;
  var  dept;
  var emp_type;
  var isActive;
  var createdby;
  String? creation_date;
  var deactiveby;
  String? decative_date;
  String? decative_reason;

  ResturantEmp({this.id, this.code, this.name,this.dept,this.emp_type,this.isActive,this.createdby,this.creation_date,this.deactiveby,this.decative_date,this.decative_reason});
  factory ResturantEmp.fromMap(Map<String, dynamic> json) => ResturantEmp(
      id: json["id"],
      code: json["code"],
      name: json["name"],
      dept: json["dept"],
      emp_type: json["emp_type"],
      isActive: json["isActive"],
      createdby: json["createdby"],
      creation_date: json["creation_date"],
      deactiveby: json["deactiveby"],
      decative_date:json["decative_date"],
      decative_reason:json["decative_reason"],

  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'name': name,
      "dept": dept,
      "emp_type": emp_type,
      "isActive": isActive,
      "createdby":createdby,
      "creation_date":creation_date,
      "deactiveby": deactiveby,
      "decative_date":decative_date,
      "decative_reason":decative_reason,
    };
  }
}
