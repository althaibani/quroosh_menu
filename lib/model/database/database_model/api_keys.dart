class ApiKeys{
  var id,date_created,
  ip_addresses,
  is_private_key,
  ignore_limits,
  level,
  key,
  reference,
  user_id;


  ApiKeys({this.id, this.date_created, this.ip_addresses, this.is_private_key,
      this.ignore_limits, this.level, this.key, this.reference, this.user_id});

  factory ApiKeys.fromMap(Map<String, dynamic> json) => ApiKeys(
      id: json["id"],
      date_created: json["date_created"],
      ip_addresses: json["ip_addresses"],
      is_private_key: json["is_private_key"],
      ignore_limits: json["ignore_limits"],
      level: json["level"],
      reference: json["reference"],
      key: json["key"],
      user_id: json["user_id"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date_created': date_created,
      'ip_addresses': ip_addresses,
      "is_private_key":is_private_key,
      'ignore_limits': ignore_limits,
      'level': level,
      'key': key,
      'reference': reference,
      "user_id":user_id
    };
  }
}
class Authorize{
  var api_key,warehouse_code,
      warehouse_id,
      biller_id,
      status;


  Authorize({this.api_key, this.warehouse_code, this.warehouse_id,
      this.biller_id, this.status});

  factory Authorize.fromMap(Map<String, dynamic> json) => Authorize(
    api_key: json["api-key"],
    warehouse_code: json["warehouse_code"],
    warehouse_id: json["warehouse_id"],
    biller_id: json["biller_id"],
    status: json["status"],
  );
  Map<String, dynamic> toMap() {
    return {
      "api-key":api_key,
      "warehouse_code": warehouse_code,
      "warehouse_id": warehouse_id,
      "biller_id": biller_id,
      "status": status,
    };
  }
}
