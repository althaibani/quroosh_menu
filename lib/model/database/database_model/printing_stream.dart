class PrintingStream{
  var id,name,printerID,invoice,allcategories,productcount;

  PrintingStream({this.id, this.name, this.printerID, this.invoice,
      this.allcategories, this.productcount});
  factory PrintingStream.fromMap(Map<String, dynamic> json) => PrintingStream(
      id: json["id"],
      name: json["name"],
      printerID: json["printerID"],
      invoice: json["invoice"],
      allcategories: json["allcategories"],
      productcount: json["productcount"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'printerID': printerID,
      "invoice": invoice,
      "allcategories": allcategories,
      "productcount": productcount
      };
  }



}