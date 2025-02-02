class PaymentType {
    var id;
    String? name;
    String? second_name;
    var isActive;
    String? icon;
    String? code;
    var isCredit;
    var ischeque;
    var isCC;

    PaymentType(
        {this.id, this.code, this.name, this.second_name, this.isActive, this.icon, this.isCredit, this.ischeque, this.isCC});

    factory PaymentType.fromMap(Map<String, dynamic> json) =>
        PaymentType(
            id: json["id"],
            code: json["code"],
            name: json["name"],
            second_name: json["second_name"],
            isActive: json["isActive"],
            icon: json["icon"],
            isCredit: json["isCredit"],
            ischeque: json["ischeque"],
            isCC: json["isCC"]
        );
    factory PaymentType.fromMapGi(Map<String, dynamic> json,Gid,payment_account_name) =>
        PaymentType(
            id: json["id"],
            code: json["code"],
            name: json["name"],
            second_name: json["second_name"],
            isActive: json["isActive"],
            icon: json["icon"],
            isCredit: json["isCredit"],
            ischeque: json["ischeque"],
            isCC: json["isCC"]
        );

    Map<String, dynamic> toMap() {
        return {
            'id': id,
            'code': code,
            'name': name,
            "second_name": second_name,
            "isActive": isActive,
            "icon": icon,
            "isCredit": isCredit,
            "ischeque": ischeque,
            "isCC": isCC
        };
    }
    Map<String, dynamic> toMapUpdate() {
        return {
            'code': code,
            'name': name,
            "second_name": second_name,
            "isActive": isActive,
            "icon": icon,
            "isCredit": isCredit,
            "ischeque": ischeque,
            "isCC": isCC
        };
    }

}


