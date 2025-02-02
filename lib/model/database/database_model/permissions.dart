class  Permissions {
  var id;
  var group_id,products_adjustments,bulk_actions,customers_deposits,customers_delete_deposit,products_barcode;
  var sales_reports,purchases_return_purchases,reports_expenses;

  Permissions(
      {this.id, this.group_id, this.products_adjustments, this.bulk_actions, this.customers_deposits, this.customers_delete_deposit,
        this.products_barcode, this.purchases_return_purchases, this.reports_expenses, this.sales_reports});

  factory Permissions.fromMap(Map<String, dynamic> json) =>
      Permissions(
          id: json["id"],
          group_id: json["group_id"],
          products_adjustments: 0,
          bulk_actions: 0,
          customers_deposits: 0,
          customers_delete_deposit: 0,
          products_barcode: 0,
          purchases_return_purchases:0,
          reports_expenses: 0,
          sales_reports: json["sales_reports"]
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      "group_id": group_id,
      "products-adjustments": products_adjustments,
      "customers-deposits": customers_deposits,
      "customers-delete_deposit": customers_delete_deposit,
      "products-barcode": products_barcode,
      "purchases-return_purchases": purchases_return_purchases,
      "reports-expenses": reports_expenses,
      "sales-reports": sales_reports,

    };
  }
}

