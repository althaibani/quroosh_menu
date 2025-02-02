import 'coupons.dart';

class RSales{
  List<ResponseSales>?responseSales;
  RSales({this.responseSales});
  factory RSales.fromMap(Map<String, dynamic> json) =>
      RSales(
        responseSales: json['sales'] != null ? List<ResponseSales>.from(json['sales'].map((x) => ResponseSales.fromMap(x))) : null,
      );
}

class ResponseSales{
  var offlinePosId,status;
  ResponseSales({this.offlinePosId,this.status});
  factory ResponseSales.fromMap(Map<String, dynamic> json) =>
      ResponseSales(
        offlinePosId: json["Offline_Pos_id"],
        status: json["status"],
      );
}
class RProducts{
  List<ResponseProducts>? responseProducts;
  RProducts({this.responseProducts});
  factory RProducts.fromMap(Map<String, dynamic> json) =>
      RProducts(
        responseProducts: json['products'] != null ? List<ResponseProducts>.from(json['products'].map((x) => ResponseProducts.fromMap(x))) : null,
      );
}

class ResponseProducts{
  var code,status;
  ResponseProducts({this.code,this.status});
  factory ResponseProducts.fromMap(Map<String, dynamic> json) =>
      ResponseProducts(
        code: json["code"],
        status: json["status"],
      );
}
class RCustomer{
  List<ResponseCustomer>?responseCustomer;
  RCustomer({this.responseCustomer});
  factory RCustomer.fromMap(Map<String, dynamic> json) =>
      RCustomer(
        responseCustomer: json['customers'] != null ? List<ResponseCustomer>.from(json['customers'].map((x) => ResponseCustomer.fromMap(x))) : null,
      );
}

class ResponseCustomer{
  var offlineId,status;
  ResponseCustomer({this.offlineId,this.status});
  factory ResponseCustomer.fromMap(Map<String, dynamic> json) =>
      ResponseCustomer(
        offlineId: json["Offline_id"],
        status: json["status"],
      );
}

class RPosRegister{
  List<ResponsePosRegister>?responsePosRegister;
  RPosRegister({this.responsePosRegister});
  factory RPosRegister.fromMap(Map<String, dynamic> json) =>
      RPosRegister(
        responsePosRegister: json['pos_register'] != null ? List<ResponsePosRegister>.from(json['pos_register'].map((x) => ResponsePosRegister.fromMap(x))) : null,
      );
}

class ResponsePosRegister{
  var offlineId,status;
  ResponsePosRegister({this.offlineId,this.status});
  factory ResponsePosRegister.fromMap(Map<String, dynamic> json) =>
      ResponsePosRegister(
        offlineId: json["Offline_id"],
        status: json["status"],
      );
}

class RPayment{
  List<ResponsePayment>?responsePayment;
  RPayment({this.responsePayment});
  factory RPayment.fromMap(Map<String, dynamic> json) =>
      RPayment(
        responsePayment: json['payments'] != null ? List<ResponsePayment>.from(json['payments'].map((x) => ResponsePayment.fromMap(x))) : null,
      );
}

class ResponsePayment{
  var offlineId,status;
  ResponsePayment({this.offlineId,this.status});
  factory ResponsePayment.fromMap(Map<String, dynamic> json) =>
      ResponsePayment(
        offlineId: json["Offline_id"],
        status: json["status"],
      );
}

class RExpenses{
  List<ResponseExpenses>?responseExpenses;
  RExpenses({this.responseExpenses});
  factory RExpenses.fromMap(Map<String, dynamic> json) =>
      RExpenses(
        responseExpenses: json['expenses'] != null ? List<ResponseExpenses>.from(json['expenses'].map((x) => ResponseExpenses.fromMap(x))) : null,
      );
}

class ResponseExpenses{
  var offlineId,status;
  ResponseExpenses({this.offlineId,this.status});
  factory ResponseExpenses.fromMap(Map<String, dynamic> json) =>
      ResponseExpenses(
        offlineId: json["Offline_id"],
        status: json["status"],
      );
}
class RCatchReceipt{
  List<ResponseCatchReceipt>?responseCatchReceipt;
  RCatchReceipt({this.responseCatchReceipt});
  factory RCatchReceipt.fromMap(Map<String, dynamic> json) =>
      RCatchReceipt(
        responseCatchReceipt: json['catch_receipts'] != null ? List<ResponseCatchReceipt>.from(json['catch_receipts'].map((x) => ResponseCatchReceipt.fromMap(x))) : null,
      );
}

class ResponseCatchReceipt{
  var offlineId,status;
  ResponseCatchReceipt({this.offlineId,this.status});
  factory ResponseCatchReceipt.fromMap(Map<String, dynamic> json) =>
      ResponseCatchReceipt(
        offlineId: json["Offline_id"],
        status: json["status"],
      );
}


class ResponseCoupon{
  var message,status,description;
  Coupons? coupon;
  ResponseCoupon({this.description,this.status,this.message,this.coupon});
  factory ResponseCoupon.fromMap(Map<String, dynamic> json) =>
      ResponseCoupon(
        message: json["message"],
        description: json["description"],
        status: json["status"],
        coupon: json['coupon'] != null ? Coupons.fromMap(json['coupon']) : null,
      );
}
