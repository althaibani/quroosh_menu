
class  SalesPost{

  var idexit_date,plate_no,emp_type,emp_id,dept,table_no,order_type,created_by,rounding,payment_term
  ,total_items,shipping,order_tax,order_tax_id,product_tax,total_discount
  ,order_discount,order_discount_id,product_discount,staff_note,note,credit,paid,surcharge,pos
  ,grand_total,warehouse_id,warehouse_code,payment_status,sale_id,sale_status
  ,return_id,return_sale_ref,discount_allowance,total,biller_id,biller,salesman_id
  ,customer,hash,due_date,customer_id,reference_no,date,Offline_Pos_id,return_sale_total,total_tax,exit_date;

  SalesPost(
  {
      this.idexit_date,
      this.plate_no,
      this.emp_type,
      this.emp_id,
      this.dept,
      this.table_no,
      this.order_type,
      this.created_by,
      this.rounding,
      this.payment_term,
      this.total_items,
      this.shipping,
      this.order_tax,
      this.order_tax_id,
      this.product_tax,
      this.total_discount,
      this.order_discount,
      this.order_discount_id,
      this.product_discount,
      this.staff_note,
      this.note,
      this.credit,
      this.paid,
      this.surcharge,
      this.pos,
      this.grand_total,
      this.warehouse_id,
      this.warehouse_code,
      this.payment_status,
      this.sale_id,
    this.salesman_id,       this.sale_status,
      this.return_id,
      this.return_sale_ref,
      this.discount_allowance,
      this.total,
      this.biller_id,
      this.biller,
      this.customer,
      this.hash,
      this.due_date,
      this.customer_id,
      this.reference_no,
      this.date,
    this.Offline_Pos_id,
    this.exit_date,
    this.total_tax,
    this.return_sale_total});

  factory SalesPost.fromMap(Map<String, dynamic> dynamic,reference,warehouse_id) => SalesPost(
    Offline_Pos_id: dynamic["id"],
    date: dynamic["date"],
    reference_no: dynamic["reference_no"],
    customer_id: dynamic["customer_id"],
    due_date: dynamic["due_date"],
    hash: dynamic["hash"],
    customer: dynamic["customer"],
    biller: dynamic["biller"],
    biller_id: dynamic["biller_id"],
    total: dynamic["total"],
    discount_allowance: dynamic["discount_allowance"],
    return_sale_ref: dynamic["return_sale_ref"],
    return_id: dynamic["return_id"],
    sale_status: dynamic["sale_status"],
    sale_id: dynamic["sale_id"],
    payment_status: dynamic["payment_status"],
    warehouse_code:"$reference",
    warehouse_id: warehouse_id,
    grand_total: dynamic["grand_total"],
    pos: 1,
    surcharge: dynamic["surcharge"],
    return_sale_total: dynamic["return_sale_total"],
    paid: dynamic["paid"],
    credit: dynamic["credit"],
    total_tax: dynamic["total_tax"],
    note: dynamic["note"],
    staff_note: dynamic["staff_note"],
      salesman_id:dynamic["salesman_id"],
    product_discount: dynamic["product_discount"],
    order_discount_id: dynamic["order_discount_id"],
    order_discount: dynamic["order_discount"],
    total_discount: dynamic["total_discount"],
    product_tax: dynamic["product_tax"],
    order_tax_id: dynamic["order_tax_id"],
    order_tax: dynamic["order_tax"],
    shipping: dynamic["shipping"],
    total_items: dynamic["total_items"],
    payment_term: dynamic["payment_term"],
    rounding: dynamic["rounding"],
    created_by: dynamic["created_by"],
    order_type: dynamic["order_type"],
    table_no: dynamic["table_no"],
    dept: dynamic["dept"],
    emp_id: dynamic["emp_id"],
    emp_type: dynamic["emp_type"],
    plate_no: dynamic["plate_no"],
    exit_date: dynamic["exit_date"]
  );
  Map<String, dynamic> toMap() {
    return {
      "Offline_Pos_id": Offline_Pos_id,
      "date": date,
      "reference_no": reference_no,
      "customer_id": customer_id,
      "due_date": due_date,
      "hash": hash,
      "customer": customer,
      "biller": biller,
      "salesman_id": salesman_id,
      "biller_id": biller_id,
      "total": total,
      "discount_allowance": discount_allowance,
      "return_sale_ref": return_sale_ref,
      "return_id": return_id,
      "sale_status": sale_status,
      "sale_id": sale_id,
      "payment_status": payment_status,
      "warehouse_code": warehouse_code,
      "warehouse_id": warehouse_id,
      "grand_total": grand_total,
      "pos": pos,
      "surcharge": surcharge,
      "return_sale_total": return_sale_total,
      "paid": paid,
      "credit": credit,
      "total_tax": total_tax,
      "note": note,
      "staff_note": staff_note,
      "product_discount": product_discount,
      "order_discount_id": order_discount_id,
      "order_discount": order_discount,
      "total_discount": total_discount,
      "product_tax": product_tax,
      "order_tax_id": order_tax_id,
      "order_tax": order_tax,
      "shipping": shipping,
      "total_items": total_items,
      "payment_term": payment_term,
      "rounding": rounding,
      "created_by": created_by,
      "order_type": order_type,
      "table_no": table_no,
      "dept": dept,
      "emp_id": emp_id,
      "emp_type": emp_type,
      "plate_no": plate_no,
      "exit_date": exit_date,
    };
  }
}
class PaymentPost{
  var pos_balance,pos_paid,note,type,created_by,cc_type,cc_year,cc_month,cc_holder
  ,cc_no,gl_payment_method_id,cheque_no,commercial_discount_id,commercial_discount
  ,paid_by,amount,date,id;

  PaymentPost({
      this.pos_balance,
      this.pos_paid,
      this.note,
      this.type,
      this.created_by,
      this.cc_type,
      this.cc_year,
      this.cc_month,
      this.cc_holder,
      this.cc_no,
      this.gl_payment_method_id,
      this.cheque_no,
      this.commercial_discount_id,
      this.commercial_discount,
      this.paid_by,
      this.amount,
      this.date,
      this.id});

  factory PaymentPost.fromMap(Map<String, dynamic> dynamic) => PaymentPost(
      id: dynamic["id"],
      date: dynamic["date"],
      amount: dynamic["amount"],
      paid_by: dynamic["paid_by"],
      commercial_discount: 0.0000,
      commercial_discount_id: null,
      cheque_no: dynamic["cheque_no"],
      gl_payment_method_id: dynamic["gl_payment_method_id"],
      cc_no: dynamic["cc_no"],
      cc_holder: dynamic["cc_holder"],
      cc_month: dynamic["cc_month"],
      cc_year: dynamic["cc_year"],
      cc_type: dynamic["cc_type"],
      created_by: dynamic["created_by"],
      type: dynamic["type"],
      note: dynamic["note"],
      pos_paid: dynamic["pos_paid"],
      pos_balance: dynamic["pos_balance"]
  );
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "date": date,
      "amount": amount,
      "paid_by": paid_by,
      "commercial_discount": commercial_discount,
      "commercial_discount_id": commercial_discount_id,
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
}

class  ItemsPost{
var promo_free,item_discount,serial_no,discount,tax,tax_rate_id,item_tax
,warehouse_code,warehouse_id,subtotal,quantity,product_unit_code,product_unit_id,real_unit_price
,unit_quantity,unit_price,net_unit_price,option_id,product_type,product_code,product_name,product_id;


ItemsPost({
      this.promo_free,
      this.item_discount,
      this.serial_no,
      this.discount,
      this.tax,
      this.tax_rate_id,
      this.item_tax,
      this.warehouse_code,
      this.warehouse_id,
      this.subtotal,
      this.quantity,
      this.product_unit_code,
      this.product_unit_id,
      this.real_unit_price,
      this.unit_quantity,
      this.unit_price,
      this.net_unit_price,
      this.option_id,
      this.product_type,
      this.product_code,
      this.product_name,
      this.product_id});

  factory ItemsPost.fromMap(Map<String, dynamic> dynamic,reference,warehouse_id) => ItemsPost(
      product_id: dynamic["product_id"],
      product_name: dynamic["product_name"],
      product_code: dynamic["product_code"],
      product_type: dynamic["product_type"],
      option_id: dynamic["option_id"],
      net_unit_price: dynamic["net_unit_price"],
      unit_price: dynamic["unit_price"],
      unit_quantity: dynamic["unit_quantity"],
      real_unit_price: dynamic["unit_price"],
      product_unit_id: dynamic["product_unit_id"],
      product_unit_code: dynamic["product_unit_code"],
      quantity: dynamic["quantity"],
      subtotal: dynamic["subtotal"],
      warehouse_id: warehouse_id,
      warehouse_code: "$reference",
      item_tax: dynamic["item_tax"],
      tax_rate_id: dynamic["tax_rate_id"],
      tax: "ضريبة النسبة الأساسية 15%",
      serial_no: dynamic["serial_no"],
      item_discount: dynamic["item_discount"],
      promo_free: dynamic["promo_free"]
);
Map<String, dynamic> toMap() {
  return {
    "product_id": product_id,
    "product_name": product_name,
    "product_code": product_code,
    "product_type": product_type,
    "option_id": option_id,
    "net_unit_price": net_unit_price,
    "unit_price": unit_price,
    "unit_quantity": unit_quantity,
    "real_unit_price": unit_price,
    "product_unit_id": product_unit_id,
    "product_unit_code": product_unit_code,
    "quantity": quantity,
    "subtotal": subtotal,
    "warehouse_id": warehouse_id,
    "warehouse_code": warehouse_code,
    "item_tax": item_tax,
    "tax_rate_id": tax_rate_id,
    "tax":tax,
    "discount": discount,
    "serial_no": serial_no,
    "item_discount": item_discount,
    "promo_free": promo_free,
  };
}
}
class NewPaymentPost{




  var sale_id,amount,date,
      Offline_id,
  paid_by,
  commercial_discount,
  commercial_discount_id,
  cheque_no,
  gl_payment_method_id,
  cc_no,
  cc_holder,
  cc_month,
  cc_year,
  cc_type,
  created_by,
  type,
  note,
  pos_paid,
  pos_balance;

  NewPaymentPost({
    this.sale_id,
    this.pos_balance,
    this.pos_paid,
    this.note,
    this.type,
    this.created_by,
    this.cc_type,
    this.cc_year,
    this.cc_month,
    this.cc_holder,
    this.cc_no,
    this.gl_payment_method_id,
    this.cheque_no,
    this.commercial_discount_id,
    this.commercial_discount,
    this.paid_by,
    this.amount,
    this.date,
    this.Offline_id});

  factory NewPaymentPost.fromMap(Map<String, dynamic> dynamic) => NewPaymentPost(
      Offline_id: dynamic["id"],
      sale_id: dynamic["sale_id"],
      date: dynamic["date"],
      amount: dynamic["amount"],
      paid_by: dynamic["paid_by"],
      commercial_discount: 0.0000,
      commercial_discount_id: null,
      cheque_no: dynamic["cheque_no"],
      gl_payment_method_id: dynamic["gl_payment_method_id"],
      cc_no: dynamic["cc_no"],
      cc_holder: dynamic["cc_holder"],
      cc_month: dynamic["cc_month"],
      cc_year: dynamic["cc_year"],
      cc_type: dynamic["cc_type"],
      created_by: dynamic["created_by"],
      type: dynamic["type"],
      note: dynamic["note"],
      pos_paid: dynamic["pos_paid"],
      pos_balance: dynamic["pos_balance"]
  );
  Map<String, dynamic> toMap() {
    return {
      "Offline_id": Offline_id,
      "sale_id": sale_id,
      "date": date,
      "amount": amount,
      "paid_by": paid_by,
      "commercial_discount": commercial_discount,
      "commercial_discount_id": commercial_discount_id,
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
}
class  UpdateSales{

  var sale_id,delivery_date,sale_status,note;

  UpdateSales({this.sale_id, this.delivery_date,this.sale_status,this.note});
  factory UpdateSales.fromMap(Map<String, dynamic> json) => UpdateSales(
    sale_id: json["id"],
    delivery_date: json["date"],
    sale_status: json["payment_status"],
    note: json["note"],
  );
  Map<String, dynamic> toMap() {
    return {
      'sale_id': sale_id,
      'delivery_date': delivery_date,
      "sale_status":sale_status,
      "note":note
    };
  }
}

class  UpdateCompanies{

  var phone, country, postal_code, state, address, cr_no, vat_no, email, name, company, id;


  UpdateCompanies({
      this.phone,
      this.country,
      this.postal_code,
      this.state,
      this.address,
      this.cr_no,
      this.vat_no,
      this.email,
      this.name,
      this.company,
      this.id});

  factory UpdateCompanies.fromMap(Map<String, dynamic> dynamic) => UpdateCompanies(
    id: dynamic["id"],
    company: dynamic["company"],
    name: dynamic["name"],
    email: dynamic["email"],
    vat_no:dynamic["vat_no"],
    cr_no:dynamic["cr_no"],
    address: dynamic["address"],
    state:dynamic["state"],
    postal_code: dynamic["postal_code"],
    country: dynamic["country"],
    phone: dynamic["phone"],
  );
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "company": company,
      "name": name,
      "email": email,
      "vat_no":vat_no,
      "cr_no":cr_no,
      "address": address,
      "state":state,
      "postal_code": postal_code,
      "country": country,
      "phone": phone,
    };
  }
}
