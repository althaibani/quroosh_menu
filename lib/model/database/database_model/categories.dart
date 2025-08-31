class  Categories{

  var id;
  String? code;
  String? name;
  String? image;
  var parent_id;
  String? slug;
  String? description;
  var hide_pos;
  var scale;
  var isTobacco;
  var api;

  bool? addCategory;
  Categories({this.id, this.code,this.isTobacco, this.name,this.image,this.parent_id,this.slug,this.description,this.hide_pos,this.scale,this.api});
  factory Categories.fromMap(Map<String, dynamic> json) {
    return Categories(
        id: json["id"],
        code: json["code"],
        name: json["name"],
        image: json["image_url"]??json["image"],
        parent_id: json["parent_id"],
        slug: json["slug"],
        description: json["description"],
        hide_pos: json["hide_pos"],
        isTobacco: json["isTobacco"],
        scale: json["scale"],
        api: json["api"]
    );
  }
  factory Categories.fromUpMap(Map<String, dynamic> json) {
    return Categories(
        id: json["id"],
        code: json["code"],
        name: json["name"],
        image: json["image_url"]??json["image"],
        parent_id: json["parent_id"],
        slug: json["slug"],
        isTobacco: json["isTobacco"],
        description: json["description"],
        hide_pos: json["hide_pos"],
        scale: json["scale"],
        api: json["api"]
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'name': name,
      "image":image,
      "parent_id": parent_id,
      "slug": slug,
      "isTobacco": isTobacco,
      'description': description,
      "hide_pos": hide_pos,
      "scale": scale,
      "api": api
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      'name': name,
      "image":image,
      "parent_id": parent_id,
      "slug": slug,
      'description': description,
      "hide_pos": hide_pos,
      "isTobacco": isTobacco,
      "scale": scale??"",
      "api": api
    };
  }
}
