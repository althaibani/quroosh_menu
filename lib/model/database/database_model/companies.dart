class  Companies {
  var id, group_id, customer_group_id, payment_term, award_points,
      price_group_id, hide_in_pos, api,updated,deposit_amount,group_name, customer_group_name, name, vat_no, company, address, cr_no,
      state, city, postal_code, country, phone, email,
      cf1,cf2, cf3, cf4, cf5, cf6, invoice_footer, code,logo, price_group_name, gst_no;

  Companies({this.id, this.group_id, this.customer_group_id, this.payment_term,
      this.award_points, this.price_group_id, this.hide_in_pos, this.api,
      this.deposit_amount, this.group_name, this.customer_group_name, this.name,
      this.vat_no, this.company, this.address, this.cr_no, this.state,
      this.city, this.postal_code, this.country, this.phone, this.email,
      this.cf1,this.cf2, this.cf3, this.cf4, this.cf5, this.cf6, this.invoice_footer,
      this.logo, this.price_group_name, this.gst_no,this.updated,this.code});

  factory Companies.fromMap(Map<String, dynamic> json) => Companies(
      id: json["id"],
      group_id: json["group_id"],
      customer_group_id: json["customer_group_id"],
      payment_term: json["payment_term"],
      award_points: json["award_points"],
      price_group_id: json["price_group_id"],
      code: json["code"],
      hide_in_pos: json["hide_in_pos"],
      api: json["api"],
      deposit_amount:json["deposit_amount"],
      group_name: json["group_name"],
      customer_group_name: json["customer_group_name"],
      name: json["name"],
      vat_no: json["vat_no"],
      company: json["company"],
      address: json["address"],
      cr_no: json["cr_no"],
      state: json["state"],
      city: json["city"],
      postal_code: json["postal_code"],
      country: json["country"],
      phone: json["phone"],
      email: json["email"],
      updated: json["updated"],
      cf1: json["cf1"],
      cf2: json["cf2"],
      cf3: json["cf3"],
      cf4: json["cf4"],
      cf5: json["cf5"],
      cf6: json["cf6"],
      invoice_footer: json["invoice_footer"],
      logo: json["logo"],
      price_group_name: json["price_group_name"],
      gst_no: json["gst_no"]
  );

  factory Companies.fromMapOnline(Map<String, dynamic> json) => Companies(
      id: json["id"],
      group_id: json["group_id"],
      customer_group_id: json["customer_group_id"],
      payment_term: json["payment_term"],
      award_points: json["award_points"],
      price_group_id: json["price_group_id"],
      hide_in_pos: json["hide_in_pos"],
      api: 1,
      deposit_amount:json["deposit_amount"],
      group_name: json["group_name"],
      customer_group_name: json["customer_group_name"],
      name: json["name"],
      vat_no: json["vat_no"],
      company: json["company"],
      address: json["address"],
      cr_no: json["cr_no"],
      state: json["state"],
      city: json["city"],
      code: json["code"],
      postal_code: json["postal_code"],
      country: json["country"],
      phone: json["phone"],
      email: json["email"],
      updated: json["updated"],
      cf1: json["cf1"],
      cf2: json["cf2"],
      cf3: json["cf3"],
      cf4: json["cf4"],
      cf5: json["cf5"],
      cf6: json["cf6"],
      invoice_footer: json["invoice_footer"],
      logo: json["logo"],
      price_group_name: json["price_group_name"],
      gst_no: json["gst_no"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'group_id': group_id,
      'customer_group_id': customer_group_id,
      "payment_term":payment_term,
      "award_points": award_points,
      "price_group_id": price_group_id,
      'hide_in_pos': hide_in_pos,
      "code": code,
      "deposit_amount": deposit_amount,
      "api": api,
      "group_name": group_name,
      'customer_group_name': customer_group_name,
      'name': name,
      'vat_no': vat_no,
      "company":company,
      "address": address,
      "cr_no": cr_no,
      'state': state,
      "city": city,
      "updated": updated,
      "postal_code": postal_code,
      "country": country,
      'phone': phone,
      'email': email,
      "cf1": cf1,
      "cf2": cf2,
      "cf3": cf3,
      "cf4":cf4,
      "cf5": cf5,
      "cf6": cf6,
      "invoice_footer": invoice_footer,
      "logo": logo,
      "price_group_name": price_group_name,
      "gst_no": gst_no
    };
  }
  Map<String, dynamic> toPostMap() {
    return {
      "company": company,
      "email": "$email",
      "customer_group_id": "$customer_group_id",
      "customer_group_name": customer_group_name,
      "vat_no": vat_no,
      "address": address,
      "state": state,
      "postal_code": postal_code,
      "country": country,
      "phone": phone,
      "cr_no": cr_no,
      "Offline_id": id,
    };
  }

}
class CustomerData {
  String? company;
  String? email;
  int? customerGroupId;
  String? customerGroupName;
  String? vatNo;
  String? address;
  String? state;
  String? postalCode;
  String? country;
  String? phone;
  String? crNo;
  int? offlineId;

  CustomerData(
      {
        required this.company,
        required this.email,
        required  this.customerGroupId,
        required  this.customerGroupName,
        required  this.vatNo,
        required  this.address,
        required  this.state,
        required  this.postalCode,
        required   this.country,
        required  this.phone,
        required  this.crNo,
        required  this.offlineId});

  CustomerData.fromJson(Map<String, dynamic> json) {
    company = json['company'];
    email = json['email'];
    customerGroupId = json['customer_group_id'];
    customerGroupName = json['customer_group_name'];
    vatNo = json['vat_no'];
    address = json['address'];
    state = json['state'];
    postalCode = json['postal_code'];
    country = json['country'];
    phone = json['phone'];
    crNo = json['cr_no'];
    offlineId = json['Offline_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['company'] = company ?? "";
    data['email'] = email ?? "";
    data['customer_group_id'] = customerGroupId ?? 0;
    data['customer_group_name'] = customerGroupName ?? "";
    data['vat_no'] = vatNo ?? "";
    data['address'] = address ?? "";
    data['state'] = state ?? "";
    data['postal_code'] = postalCode ?? "";
    data['country'] = country ?? "";
    data['phone'] = phone ?? "";
    data['cr_no'] = crNo ?? "";
    data['Offline_id'] = offlineId ?? 0;
    return data;
  }
}
class CustomerModel {
  List<CustomerData>? customer;

  CustomerModel({this.customer});

  CustomerModel.fromJson(Map<String, dynamic> json) {
    if (json['customer'] != null) {
      customer = <CustomerData>[];
      json['customer'].forEach((v) {
        customer!.add( CustomerData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    if (customer != null) {
      data['customer'] = customer!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
