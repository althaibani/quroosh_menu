class Expenses {
  var id;
  var date;
  var reference;
  var amount;
  var total;
  var orderTaxId;
  var totalTax;
  var grandTotal;
  var paid;
  var paymentStatus;
  var note;
  var createdBy;
  var attachment;
  var categoryId;
  var warehouseId;
  var other;
  var api;
  var warehouseCode;

  Expenses({
     this.id,
     this.date,
     this.reference,
     this.amount,
     this.total= 0.00,
    this.orderTaxId,
    this.totalTax = 0.0000,
    this.grandTotal= 0.00,
     this.paid,
    this.paymentStatus = 'pending',
    this.note,
     this.createdBy,
    this.attachment,
    this.categoryId,
    this.warehouseId,
     this.other,
     this.api,
    this.warehouseCode,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'reference': reference,
      'amount': amount,
      'total': total,
      'order_tax_id': orderTaxId,
      'total_tax': totalTax,
      'grand_total': grandTotal,
      'paid': paid,
      'payment_status': paymentStatus,
      'note': note,
      'created_by': createdBy,
      'attachment': attachment,
      'category_id': categoryId,
      'warehouse_id': warehouseId,
      'other': other,
      'api': api,
      'warehouse_code': warehouseCode,
    };
  }
  Map<String, dynamic> toPostMap() {
    return {
      "reference": reference,
      "Offline_id": id,
      "date": date,
      "amount": amount,
      "paid": paid,
      "total": total,
      "order_tax_id": other,
      "total_tax": totalTax,
      "grand_total": grandTotal,
      "payment_status": paymentStatus,
      "other": other,
      "created_by": createdBy,
      "note": note,
      "category_id": warehouseId
    };
  }

  static Expenses fromMap(Map<String, dynamic> map) {
    return Expenses(
      id: map['id'],
      date: map['date'],
      reference: map['reference'],
      amount: map['amount'],
      total: map['total'],
      orderTaxId: map['order_tax_id'],
      totalTax: map['total_tax'],
      grandTotal: map['grand_total'],
      paid: map['paid'],
      paymentStatus: map['payment_status'],
      note: map['note'],
      createdBy: map['created_by'],
      attachment: map['attachment'],
      categoryId: map['category_id'],
      warehouseId: map['warehouse_id'],
      other: map['other'],
      api: map['api'],
      warehouseCode: map['warehouse_code'],
    );
  }
}