class  Warehouses{

  var id;
  var code;
  var name;
  var address;
  var map;
  var phone;
  var email;
  var price_group_id;
  var pos,logo_image_url;
  var cr_no;
  var isTobacco;
  var vat_reg_no;
  Warehouses({this.id, this.code,this.isTobacco,this.name,this.address,this.map,this.phone,this.email,this.logo_image_url,this.price_group_id,this.pos,this.cr_no,this.vat_reg_no});
  factory Warehouses.fromMap(Map<String, dynamic> json) => Warehouses(
    id: json["id"],
    code: json["code"],
    name: json["name"],
    address: json["address"].toString(),
      map: json["map"],
      logo_image_url: json["logo_image_url"],
    phone: json["phone"],
    email: json["email"],
      price_group_id: json["price_group_id"],
      isTobacco: json["isTobacco"],
    pos: json["pos"]==null?1:json["pos"],
    cr_no:json["cr_no"],
    vat_reg_no:json["vat_reg_no"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'name': name,
      "address": address,
      "map": map,
      "phone": phone,
      "email": email,
      "price_group_id": price_group_id,
      "isTobacco": isTobacco,
      "pos": pos,
      "cr_no":cr_no,
      "vat_reg_no":vat_reg_no,
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      'code': code,
      'name': name,
      "address": address,
      "map": map,
      "phone": phone,
      "email": email,
      "price_group_id": price_group_id,
      "pos": pos,
      "cr_no":cr_no,
      "isTobacco": isTobacco,
      "vat_reg_no":vat_reg_no,
    };
  }
}
