class  Currencies{
  var id,symbol, auto_update, rate, name, code;
  Currencies({
      this.id,
      this.code,
      this.name,
      this.rate,
      this.auto_update,
      this.symbol});
  factory Currencies.fromMap(Map<String, dynamic> json) => Currencies(
      id: json["id"],
      code: json["code"],
      name: json["name"],
      rate:  json["rate"],
      auto_update:  json["auto_update"],
      symbol: json["symbol"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      "code": code,
      "name": name,
      "rate": rate,
      "auto_update": auto_update,
      "symbol": symbol
    };
  }
}
