class PillResponseModel {
  List<SSales>? sSales;
  List<dynamic>? sExpenses;
  List<dynamic>? sPayment;
  List<dynamic>? sProduct;
  List<dynamic>? sCustomer;
  List<dynamic>? sPosRegister;

  PillResponseModel(
      {this.sSales,
        this.sExpenses,
        this.sPayment,
        this.sProduct,
        this.sCustomer,
        this.sPosRegister});

  PillResponseModel.fromJson(Map<String, dynamic> json) {
    if (json['s_sales'] != null) {
      sSales = <SSales>[];
      json['s_sales'].forEach((v) {
        sSales!.add(new SSales.fromJson(v));
      });
    }
    if (json['s_expenses'] != null) {
      sExpenses = <Null>[];
      json['s_expenses'].forEach((v) {
        // sExpenses!.add(new Null.fromJson(v));
      });
    }
    if (json['s_payment'] != null) {
      sPayment = <Null>[];
      json['s_payment'].forEach((v) {
        // sPayment!.add(new Null.fromJson(v));
      });
    }
    if (json['s_product'] != null) {
      sProduct = <Null>[];
      json['s_product'].forEach((v) {
        // sProduct!.add(new Null.fromJson(v));
      });
    }
    if (json['s_customer'] != null) {
      sCustomer = <Null>[];
      json['s_customer'].forEach((v) {
        // sCustomer!.add(new Null.fromJson(v));
      });
    }
    if (json['s_pos_register'] != null) {
      sPosRegister = <Null>[];
      json['s_pos_register'].forEach((v) {
        // sPosRegister!.add(new Null.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.sSales != null) {
      data['s_sales'] = this.sSales!.map((v) => v.toJson()).toList();
    }
    if (this.sExpenses != null) {
      // data['s_expenses'] = this.sExpenses!.map((v) => v.toJson()).toList();
    }
    if (this.sPayment != null) {
      // data['s_payment'] = this.sPayment!.map((v) => v.toJson()).toList();
    }
    if (this.sProduct != null) {
      // data['s_product'] = this.sProduct!.map((v) => v.toJson()).toList();
    }
    if (this.sCustomer != null) {
      // data['s_customer'] = this.sCustomer!.map((v) => v.toJson()).toList();
    }
    if (this.sPosRegister != null) {
      // data['s_pos_register'] =
          // this.sPosRegister!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SSales {
  String? id;
  String? hash;
  String? onlineId;

  SSales({this.id, this.hash, this.onlineId});

  SSales.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    hash = json['hash'];
    onlineId = json['online_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['hash'] = this.hash;
    data['online_id'] = this.onlineId;
    return data;
  }
}