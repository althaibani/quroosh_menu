class  Currencies{
  var id,symbol, auto_update, rate, name, code,symbol_logo_url;
  Currencies({
      this.id,
      this.code,
    this.name,
    this.symbol_logo_url,
      this.rate,
      this.auto_update,
      this.symbol});
  factory Currencies.fromMap(Map<String, dynamic> json) => Currencies(
      id: json["id"],
      code: json["code"],
      name: json["name"],
      rate:  json["rate"],
      auto_update:  json["auto_update"],
      symbol_logo_url:  json["symbol_logo_url"],
      symbol: json["symbol"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      "code": code,
      "name": name,
      "rate": rate,
      "auto_update": auto_update,
      "symbol_logo_url": symbol_logo_url,
      "symbol": symbol
    };
  }
}
