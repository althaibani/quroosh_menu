class  ResturantEmpTypes{

  var id;
  String? name;
  String? title;

  ResturantEmpTypes({this.id, this.name,this.title});
  factory ResturantEmpTypes.fromMap(Map<String, dynamic> json) => ResturantEmpTypes(
      id: json["id"],
      name: json["name"],
      title: json["title"],

  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      "title":title,

    };
  }
}
