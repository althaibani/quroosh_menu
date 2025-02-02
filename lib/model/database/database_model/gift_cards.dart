class GiftCards{

  var id,date,card_no,value,customer_id,customer,balance,expiry,created_by;
  GiftCards({
      this.id,
      this.date,
      this.card_no,
      this.value,
      this.customer_id,
      this.customer,
      this.balance,
      this.expiry,
      this.created_by});

  factory GiftCards.fromMap(Map<String, dynamic> json) => GiftCards(
      id: json["id"],
      date: json["date"],
      card_no: json["card_no"],
      value: json["value"],
      customer_id: json["customer_id"],
      customer: json["customer"],
      balance: json["balance"],
      expiry: json["expiry"],
      created_by:json["created_by"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'card_no': card_no,
      "value": value,
      "customer_id": customer_id,
      "customer": customer,
      "balance": balance,
      "expiry": expiry,
      "created_by": created_by
    };
  }

}