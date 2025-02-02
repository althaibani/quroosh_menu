import 'package:quroosh_menu/model/database/database_model/sale_items.dart';

import '../../../controller/helper/number_converter.dart';

class  Orders {
  var id, date, reference_no, customer_id
  , customer
  , biller_id
  , biller
  , warehouse_id
  , note
  , staff_note
  , total
  , product_discount
  , order_discount_id
  , total_discount
  , order_discount
  , product_tax
  , order_tax_id
  , order_tax
  , total_tax
  , shipping
  , grand_total
  , sale_status
  , payment_status
  , payment_term
  , due_date
  , created_by
  , updated_by
  , updated_at
  , total_items,waiter_id
  , pos
  , paid
  , return_id
  , surcharge
  , attachment
  , return_sale_ref
  , sale_id
  , return_sale_total
  , rounding
  , suspend_note
  , api
  , shop
  , address_id
  , reserve_id
  , hash
  , manual_payment
  , cgst
  , sgst
  , igst
  , payment_method
  , table_id
  , emp_id
  , order_type
  , online_id
  , warehouse_code
  , dept
  , table_no
  , emp_type
  , plate_no
  , exit_date,accepted,sent;
  List<SaleItems>?items;

  Orders({this.id,
    this.date,
    this.reference_no,
    this.customer_id,
    this.customer,
    this.biller_id,
    this.biller,
    this.warehouse_id,
    this.note,
    this.staff_note,
    this.total,
    this.product_discount,
    this.sent,
    this.accepted,
    this.order_discount_id,
    this.total_discount,
    this.order_discount,
    this.product_tax,
    this.order_tax_id,
    this.order_tax,
    this.total_tax,
    this.shipping,
    this.grand_total,
    this.sale_status,
    this.payment_status,
    this.payment_term,
    this.due_date,
    this.created_by,
    this.waiter_id,
    this.updated_by,
    this.updated_at,
    this.total_items,
    this.pos,
    this.paid,
    this.return_id,
    this.surcharge,
    this.attachment,
    this.return_sale_ref,
    this.sale_id,
    this.return_sale_total,
    this.rounding,
    this.suspend_note,
    this.api,
    this.shop,
    this.address_id,
    this.reserve_id,
    this.hash,
    this.manual_payment,
    this.cgst,
    this.sgst,
    this.igst,
    this.payment_method,
    this.table_id,
    this.emp_id,
    this.order_type,
    this.online_id,
    this.warehouse_code,
    this.dept,
    this.table_no,
    this.emp_type,
    this.items,
    this.plate_no,
    this.exit_date});

  factory Orders.fromMap(Map<String, dynamic> json) =>
      Orders(
          id: json["id"],
          date: json["date"],
          reference_no: json["reference_no"],
          customer_id: json["customer_id"],
          customer:json["customer"],
          biller_id: json["biller_id"],
          biller: json["biller"],
          warehouse_id: json["warehouse_id"],
          note: json["note"],
          waiter_id: json["waiter_id"],
          staff_note: json["staff_note"],
          total: json["total"],
          product_discount: json["product_discount"],
          order_discount_id: json["order_discount_id"],
          total_discount: json["total_discount"],
          order_discount: json["order_discount"],
          product_tax: json["product_tax"],
          order_tax_id: json["order_tax_id"],
          order_tax: json["order_tax"],
          total_tax: json["total_tax"],
          shipping: json["shipping"],
          grand_total: json["grand_total"],
          sale_status: json["sale_status"],
          payment_status: json["payment_status"],
          payment_term: json["payment_term"],
          due_date: json["due_date"],
          created_by: json["created_by"],
          updated_by: json["updated_by"],
          sent: json["sent"],
          accepted: json["accepted"],
          updated_at: json["updated_at"],
          total_items: json["total_items"],
          pos: json["pos"],
          paid: json["paid"],
          return_id: json["return_id"],
          surcharge: json["surcharge"],
          attachment: json["attachment"],
          return_sale_ref: json["return_sale_ref"],
          sale_id: json["sale_id"],
          return_sale_total: json["return_sale_total"],
          rounding: json["rounding"],
          suspend_note: json["suspend_note"],
          api: json["api"],
          shop: json["shop"],
          address_id: json["address_id"],
          reserve_id: json["reserve_id"],
          hash: json["hash"],
          manual_payment: json["manual_payment"],
          cgst: json["cgst"],
          sgst: json["sgst"],
          igst: json["igst"],
          payment_method: json["payment_method"],
          table_id: json["table_id"],
          emp_id: json["emp_id"],
          order_type: json["order_type"],
          online_id: json["online_id"],
          warehouse_code: json["warehouse_code"],
          dept: json["dept"],
          table_no: json["table_no"],
          emp_type: json["emp_type"],
          plate_no: json["plate_no"],
          exit_date: json["exit_date"]
      );
  factory Orders.fromToServer(Map<String, dynamic> json,items) =>
      Orders(
          id: json["id"],
          date: json["date"],
          reference_no: json["reference_no"],
          customer_id: json["customer_id"],
          customer:json["customer"],
          biller_id: json["biller_id"],
          biller: json["biller"],
          warehouse_id: json["warehouse_id"],
          note: json["note"],
          staff_note: json["staff_note"],
          total: json["total"],
          sent: json["sent"],
          accepted: json["accepted"],
          product_discount: json["product_discount"],
          order_discount_id: json["order_discount_id"],
          total_discount: json["total_discount"],
          order_discount: json["order_discount"],
          product_tax: json["product_tax"],
          order_tax_id: json["order_tax_id"],
          order_tax: json["order_tax"],
          total_tax: json["total_tax"],
          shipping: json["shipping"],
          grand_total: json["grand_total"],
          sale_status: json["sale_status"],
          payment_status: json["payment_status"],
          payment_term: json["payment_term"],
          due_date: json["due_date"],
          created_by: json["created_by"],
          updated_by: json["updated_by"],
          updated_at: json["updated_at"],
          total_items: json["total_items"],
          pos: json["pos"],
          paid: json["paid"],
          waiter_id: json["waiter_id"],
          return_id: json["return_id"],
          surcharge: json["surcharge"],
          attachment: json["attachment"],
          return_sale_ref: json["return_sale_ref"],
          sale_id: json["sale_id"],
          return_sale_total: json["return_sale_total"],
          rounding: json["rounding"],
          suspend_note: json["suspend_note"],
          api: json["api"],
          shop: json["shop"],
          address_id: json["address_id"],
          reserve_id: json["reserve_id"],
          hash: json["hash"],
          manual_payment: json["manual_payment"],
          cgst: json["cgst"],
          sgst: json["sgst"],
          igst: json["igst"],
          payment_method: json["payment_method"],
          table_id: json["table_id"],
          emp_id: json["emp_id"],
          order_type: json["order_type"],
          online_id: json["online_id"],
          warehouse_code: json["warehouse_code"],
          dept: json["dept"],
          table_no: json["table_no"],
          emp_type: json["emp_type"],
          plate_no: json["plate_no"],
          exit_date: json["exit_date"],
          items: items
      );

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "date": date,
      "reference_no": reference_no,
      "customer_id": customer_id,
      "customer":customer,
      "biller_id": biller_id,
      "biller": biller,
      "warehouse_id": warehouse_id,
      "note": note,
      "staff_note": staff_note,
      "waiter_id": waiter_id,
      "total": total,
      "product_discount": product_discount,
      "order_discount_id": order_discount_id,
      "total_discount": total_discount,
      "order_discount": order_discount,
      "product_tax": product_tax,
      "order_tax_id": order_tax_id,
      "order_tax": order_tax,
      "total_tax": total_tax,
      "shipping": shipping,
      "grand_total": grand_total,
      "sale_status": sale_status,
      "payment_status": payment_status,
      "payment_term": payment_term,
      "due_date": due_date,
      "created_by": created_by,
      "updated_by": updated_by,
      "updated_at": updated_at,
      "total_items": total_items,
      "pos": pos,
      "paid": paid,
      "return_id": return_id,
      "surcharge": surcharge,
      "attachment": attachment,
      "return_sale_ref": return_sale_ref,
      "sale_id": sale_id,
      "return_sale_total": return_sale_total,
      "rounding": rounding,
      "suspend_note": suspend_note,
      "api": api,
      "shop": shop,
      "address_id": address_id,
      "reserve_id": reserve_id,
      'hash': hash,
      "manual_payment": manual_payment,
      "cgst": cgst,
      "sgst": sgst,
      "sent": sent,
      "accepted": accepted,
      "igst": igst,
      "payment_method": payment_method,
      "table_id": table_id,
      "emp_id": emp_id,
      "order_type": order_type,
      "online_id": online_id,
      "warehouse_code": warehouse_code,
      "dept": dept,
      "table_no": table_no,
      "emp_type": emp_type,
      "plate_no": plate_no,
      "exit_date": exit_date
    };
  }
  Map<String, dynamic> toServer() {
    return {
      "id": id,
      "date": date,
      "reference_no": reference_no,
      "customer_id": customer_id,
      "customer":customer,
      "waiter_id": waiter_id,
      "biller_id": biller_id,
      "biller": biller,
      "warehouse_id": warehouse_id,
      "note": note,
      "staff_note": staff_note,
      "total": NumberConverter.convertPriceDoubleServer(total),
      "product_discount": product_discount,
      "sent": sent,
      "accepted": accepted,
      "order_discount_id": order_discount_id,
      "total_discount": total_discount,
      "order_discount": order_discount,
      "product_tax": product_tax,
      "order_tax_id": order_tax_id,
      "order_tax": NumberConverter.convertPriceDoubleServer(order_tax),
      "total_tax": NumberConverter.convertPriceDoubleServer(total_tax),
      "shipping": shipping,
      "grand_total": NumberConverter.convertPriceDoubleServer(grand_total),
      "sale_status": sale_status,
      "payment_status": payment_status,
      "payment_term": payment_term,
      "due_date": due_date,
      "created_by": created_by,
      "updated_by": updated_by,
      "updated_at": updated_at,
      "total_items": total_items,
      "pos": pos,
      "paid": paid,
      "return_id": return_id,
      "surcharge": surcharge,
      "attachment": attachment,
      "return_sale_ref": return_sale_ref,
      "sale_id": sale_id,
      "return_sale_total": return_sale_total,
      "rounding": rounding,
      "suspend_note": suspend_note,
      "api": api,
      "shop": shop,
      "address_id": address_id,
      "reserve_id": reserve_id,
      'hash': hash,
      "manual_payment": manual_payment,
      "cgst": cgst,
      "sgst": sgst,
      "igst": igst,
      "payment_method": payment_method,
      "table_id": table_id,
      "emp_id": emp_id,
      "order_type": order_type,
      "online_id": online_id,
      "warehouse_code": warehouse_code,
      "dept": dept,
      "table_no": table_no,
      "emp_type": emp_type,
      "plate_no": plate_no,
      "exit_date": exit_date,
      "items":  items?.map((item) => item.toPostMap()).toList(),
    };
  }
}