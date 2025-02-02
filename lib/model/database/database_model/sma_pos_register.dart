class  SmaPosRegister{

  var id,
  date,
  user_id,
  cash_in_hand,
  total_cash,
  status,
  total_cheques,
  total_cc_slips,
  total_cash_submitted,
  total_cheques_submitted,
  total_cc_slips_submitted,
  note,
  closed_at,
  transfer_opened_bills,
  closed_by,
  api,
  total_cc,
  invoice_count,
  cash_in_hand_clearance;

  SmaPosRegister({
    this.id,
    this.date,
    this.user_id,
    this.cash_in_hand,
    this.total_cash,
    this.status,
    this.total_cheques,
    this.total_cc_slips,
    this.total_cash_submitted,
    this.total_cheques_submitted,
    this.total_cc_slips_submitted,
    this.note,
    this.closed_at,
    this.transfer_opened_bills,
    this.closed_by,
    this.api,
    this.total_cc,
    this.invoice_count,
    this.cash_in_hand_clearance});

  factory SmaPosRegister.fromMap(Map<String, dynamic> json) => SmaPosRegister(
    id: json["id"],
    date: json["date"],
    user_id: json["user_id"],
    cash_in_hand: json["cash_in_hand"],
    total_cash: json["total_cash"],
    status: json["status"],
    total_cheques: json["total_cheques"],
    total_cc_slips: json["total_cc_slips"],
    total_cash_submitted: json["total_cash_submitted"],
    total_cheques_submitted: json["total_cheques_submitted"],
    total_cc_slips_submitted: json["total_cc_slips_submitted"],
    note: json["note"],
    closed_at: json["closed_at"],
    transfer_opened_bills: json["transfer_opened_bills"],
    closed_by: json["closed_by"],
    api: json["api"],
    total_cc: json["total_cc"],
    invoice_count: json["invoice_count"],
    cash_in_hand_clearance: json["cash_in_hand_clearance"]
  );


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'cash_in_hand_clearance': cash_in_hand_clearance,
      'invoice_count': invoice_count,
      'total_cc': total_cc,
      'api': api,
      'closed_by': closed_by,
      'transfer_opened_bills': transfer_opened_bills,
      'closed_at': closed_at,
      'note': note,
      'total_cc_slips_submitted': total_cc_slips_submitted,
      'total_cheques_submitted': total_cheques_submitted,
      'total_cash_submitted': total_cash_submitted,
      'total_cc_slips': total_cc_slips,
      'total_cheques': total_cheques,
      'status': status,
      'total_cash': total_cash,
      'cash_in_hand': cash_in_hand,
      'user_id': user_id

    };
  }
  Map<String, dynamic> toPostMap() {
    return {
      "Offline_id": id,
      "date": date,
      "user_id": user_id,
      "cash_in_hand": cash_in_hand,
      "status": status,
      "total_cash": total_cash,
      "total_cheques": total_cheques,
      "total_cc_slips": total_cc_slips,
      "total_cash_submitted":total_cash_submitted,
      "total_cheques_submitted":total_cheques_submitted,
      "total_cc_slips_submitted": total_cc_slips_submitted,
      "note": note,
      "closed_at": closed_at,
      "transfer_opened_bills":transfer_opened_bills,
      "closed_by": closed_by,
      "total_cc":total_cc,
      "invoice_count": invoice_count,
      "cash_in_hand_clearance": cash_in_hand_clearance

    };
  }
}
class  CashierStatistics{

  var totalAmount,totalDiscount,totalInBox,totalCredit,totalTax,totalPaid,totalGrandTotal,invoiceCount,cashPaid,networkPaid;
  var totalAmountReturn,totalPaidReturn,totalGrandTotalReturn,
      invoiceCountReturn,cashPaidReturn,networkPaidReturn,totalCreditReturn;

  CashierStatistics({this.totalAmount, this.totalDiscount, this.totalTax,
    this.totalPaid, this.totalGrandTotal, this.invoiceCount,this.networkPaid,
    this.cashPaid});


  factory CashierStatistics.fromMap(Map<String, dynamic> json) => CashierStatistics(
    totalAmount: json["SUM(a.amount)"],
    totalDiscount: json["SUM(b.total_discount)"],
    totalTax: json["SUM(b.total_tax)"],
    totalPaid: json["SUM(b.paid)"],
    totalGrandTotal: json["SUM(b.grand_total)"],
    invoiceCount: json["COUNT(b.id)"],
    cashPaid: json["cash_paid"],
    networkPaid: json["non_cash_paid"],
  );


  Map<String, dynamic> toMap() {
    return {
      'totalAmount': totalAmount,
      'totalDiscount': totalDiscount,
      'totalTax': totalTax,
      'totalPaid': totalPaid,
      'totalGrandTotal': totalGrandTotal,
      'invoiceCount': invoiceCount,
    };
  }
}
class  CashierStatisticsCustomer{

  var customer, SUMGrandTotal;
  CashierStatisticsCustomer({this.customer, this.SUMGrandTotal});


  factory CashierStatisticsCustomer.fromMap(Map<String, dynamic> json) => CashierStatisticsCustomer(
    SUMGrandTotal: json["SUM(grand_total)"],
    customer: json["customer"],
  );



}
class  CashierStatisticsProducts{

  var unit_quantity, product_name,subtotal;
  CashierStatisticsProducts({this.unit_quantity, this.product_name,this.subtotal});

  factory CashierStatisticsProducts.fromMap(Map<String, dynamic> json) => CashierStatisticsProducts(
    product_name: json["product_name"],
    unit_quantity: json["sum(a.unit_quantity)"],
    subtotal: json["sum(a.subtotal)"],
  );

}
class  CashierStatisticsCategories{

  var categoryId, categoryName,sumUnitQuantity,sumTotal;
  List<CashierStatisticsProducts>? cashierStatisticsProducts;
  CashierStatisticsCategories({this.categoryId, this.categoryName,this.sumUnitQuantity,this.sumTotal});

  factory CashierStatisticsCategories.fromMap(Map<String, dynamic> json) => CashierStatisticsCategories(
    categoryId: json["category_name"],
    categoryName: json["name"],
    sumUnitQuantity: json["sum(unit_quantity)"],
    sumTotal: json["sum(subtotal)"],
  );
}
