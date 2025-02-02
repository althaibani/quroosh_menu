class PrintingStreamProducts{
  var streamID,productId;

  PrintingStreamProducts({this.streamID, this.productId});
  factory PrintingStreamProducts.fromMap(Map<String, dynamic> json) => PrintingStreamProducts(
      streamID: json["streamID"],
      productId: json["productId"]
  );
  Map<String, dynamic> toMap() {
    return {
      'streamID': streamID,
      "productId": productId
    };
  }
}
class PrintingStreamCategories{
  var streamID,categoryID;

  PrintingStreamCategories({this.streamID, this.categoryID});
  factory PrintingStreamCategories.fromMap(Map<String, dynamic> json) => PrintingStreamCategories(
      streamID: json["streamID"],
      categoryID: json["categoryID"]
  );
  Map<String, dynamic> toMap() {
    return {
      'streamID': streamID,
      "categoryID": categoryID
    };
  }
}
