

class  Payments {
  var id,date,sale_id,return_id,purchase_id,reference_no,transaction_id,cheque_no,paid_by,cc_no,cc_holder
  ,cc_month,cc_year,cc_type,gl_payment_method_id,amount,currency,created_by,attachment,type,
  note,pos_paid,pos_balance,approval_code,pay_type_id,api,payment_account_name,paymentNameType,paymentENameType,payment_id,track_id,tran_data;
  bool? addPayment=false;

  Payments({
      this.id,
      this.date,
      this.sale_id,
      this.return_id,
      this.purchase_id,
      this.reference_no,
      this.transaction_id,
      this.cheque_no,
      this.paid_by,
      this.cc_no,
      this.cc_holder,
      this.cc_month,
      this.cc_year,
      this.cc_type,
    this.gl_payment_method_id,
    this.tran_data,
    this.payment_id,
    this.track_id,
    this.addPayment,
    this.amount,
    this.currency,
    this.paymentENameType,
    this.paymentNameType,
      this.created_by,
      this.attachment,
      this.type,
      this.note,
      this.pos_paid,
      this.pos_balance,
      this.approval_code,
      this.pay_type_id,
      this.api,
      this.payment_account_name});

  factory Payments.fromMap(Map<String, dynamic> json) =>
      Payments(
          id: json["id"],
          date: json["date"],
          sale_id: json["sale_id"],
          return_id: json["return_id"],
          purchase_id:json["purchase_id"],
          reference_no: json["reference_no"],
          transaction_id: json["transaction_id"],
          cheque_no: json["cheque_no"],
          paid_by: json["paid_by"],
          cc_no: json["cc_no"],
          cc_holder: json["cc_holder"],
          cc_month: json["cc_month"],
          cc_year: json["cc_year"],
          cc_type: json["cc_type"],
          gl_payment_method_id: json["gl_payment_method_id"],
          amount: json["amount"],
          currency: json["currency"],
          created_by: json["created_by"],
          attachment: json["attachment"],
          type: json["type"],
          note: json["note"],
          pos_paid: json["pos_paid"],
          pos_balance: json["pos_balance"],
          approval_code: json["approval_code"],
          payment_id: json["payment_id"],
          track_id: json["track_id"],
          tran_data: json["tran_data"],
          pay_type_id: json["pay_type_id"],
          api: json["api"],
          payment_account_name: json["payment_account_name"]
      );
  factory Payments.fromPaymentInvoice(Map<String, dynamic> json) =>
      Payments(
          paid_by: json["paid_by"],
          cc_type: json["cc_type"],
          gl_payment_method_id: json["gl_payment_method_id"],
          amount: 0.00,
          addPayment:false,
          paymentENameType: json["paymentENameType"],
          paymentNameType: json["paymentNameType"],
          pos_paid: 0.00,
          pos_balance: 0,
          type: 'received',
          approval_code: json["approval_code"],
          pay_type_id: json["pay_type_id"],
          api: 0,
          payment_account_name: json["payment_account_name"]
      );

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "sale_id":sale_id,
      "date": date,
      "return_id": return_id,
      "purchase_id":purchase_id,
      'reference_no': reference_no,
      "transaction_id": transaction_id,
      "cheque_no": cheque_no,
      "paid_by": paid_by,
      "cc_no": cc_no,
      'cc_holder': cc_holder,
      'cc_month':cc_month,
      "cc_year": cc_year,
      "cc_type": cc_type,
      "gl_payment_method_id": gl_payment_method_id,
      "amount": amount,
      "currency": currency,
      "created_by": created_by,
      "attachment": attachment,
      "type": type,
      "note": note,
      "pos_paid": pos_paid,
      "pos_balance": pos_balance,
      "approval_code": approval_code,
      "track_id": track_id,
      "tran_data": tran_data,
      "payment_id": payment_id,
      "pay_type_id": pay_type_id,
      "api": api,
      "payment_account_name": payment_account_name
    };
  }
  Map<String, dynamic> toPostMap() {
    return {
      "id": id,
      "date": date,
      "amount": amount,
      "paid_by": paid_by,
      "commercial_discount":  0.0000,
      "commercial_discount_id": null,
      "cheque_no": cheque_no,
      "gl_payment_method_id": gl_payment_method_id,
      "cc_no": cc_no,
      "cc_holder": cc_holder,
      "cc_month": cc_month,
      "cc_year": cc_year,
      "cc_type": cc_type,
      "created_by": created_by,
      "type": type,
      "note": note,
      "pos_paid": pos_paid,
      "pos_balance": pos_balance
    };
  }
  Map<String, dynamic> toPostMapPaid() {
    return {
      "date":date,
      "amount": amount,
      "paid_by": paid_by,
      "Offline_id":id,
      "sale_id":sale_id,
      "commercial_discount": 0.0000,
      "commercial_discount_id": null,
      "cheque_no": cheque_no,
      "gl_payment_method_id": gl_payment_method_id,
      "cc_no": cc_no,
      "cc_holder": cc_holder,
      "cc_month": cc_month,
      "cc_year": cc_year,
      "cc_type": cc_type,
      "created_by": created_by,
      "type": type,
      "note": note,
      "pos_paid": pos_paid,
      "pos_balance": pos_balance,
      "reference_no": reference_no,
    };
  }
  Map<String, dynamic> toMapPaidVisa() {
    return {
      "paid_by": paid_by,
      "cc_type": cc_type,
      "gl_payment_method_id": gl_payment_method_id,
      "amount": 0.00,
      "paymentENameType": paymentENameType,
      "paymentNameType": paymentNameType,
      "pos_paid": 0.00,
      "pos_balance": 0,
      "type": 'received',
      "approval_code": approval_code,
      "pay_type_id": pay_type_id,
      "api": 0,
      "payment_account_name":payment_account_name
    };
  }
}