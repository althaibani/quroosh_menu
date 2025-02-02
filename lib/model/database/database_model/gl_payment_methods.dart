class  GlPaymentMethods{
  var id;
  var payment_name;
  var payment_ename;
  var commisson_perc;
  var payment_account;
  var commisson_account;
  var description;
  var payment_cc_id;
  var payment_type;
  var tax_rate;
  var casher_id;
  var payment_account_name;

  GlPaymentMethods({
      this.id,
      this.payment_name,
      this.payment_ename,
      this.commisson_perc,
      this.payment_account,
      this.commisson_account,
      this.description,
      this.payment_cc_id,
      this.payment_type,
      this.tax_rate,
      this.casher_id,
      this.payment_account_name});
  factory GlPaymentMethods.fromMap(Map<String, dynamic> json) => GlPaymentMethods(
      id: json["id"],
      payment_name: json["payment_name"],
      payment_ename: json["payment_ename"],
      commisson_perc:  json["commisson_perc"],
      payment_account:  json["payment_account"],
      commisson_account: json["commisson_account"],
      description: json["description"],
      payment_cc_id: json["payment_cc_id"],
      payment_type: json["payment_type"],
      tax_rate:  json["tax_rate"],
      casher_id:  json["casher_id"],
      payment_account_name: json["payment_account_name"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      "payment_name": payment_name,
      "payment_ename": payment_ename,
      "commisson_perc": commisson_perc,
      "payment_account": payment_account,
      "commisson_account": commisson_account,
      'description': description,
      "payment_cc_id": payment_cc_id,
      "payment_type": payment_type,
      "tax_rate": tax_rate,
      "casher_id": casher_id,
      "payment_account_name": payment_account_name
    };
  }
  Map<String, dynamic> toMapUpdate() {
    return {
      "payment_name": payment_name,
      "payment_ename": payment_ename,
      "commisson_perc": commisson_perc,
      "payment_account": payment_account,
      "commisson_account": commisson_account,
      'description': description,
      "payment_cc_id": payment_cc_id,
      "payment_type": payment_type,
      "tax_rate": tax_rate,
      "casher_id": casher_id,
      "payment_account_name": payment_account_name
    };
  }
}
