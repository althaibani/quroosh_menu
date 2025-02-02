class RAuthorize{
  var warehouseId, warehouseCode, billerId, apiKey,status,message,groupId;

  RAuthorize({this.warehouseId, this.warehouseCode, this.billerId, this.apiKey,
      this.status,this.message,this.groupId});

  factory RAuthorize.fromMap(Map<String, dynamic> json) => RAuthorize(
    warehouseId: json["warehouse_id"],
    warehouseCode: json["warehouse_code"],
    billerId: json["biller_id"],
    status: json["status"],
    apiKey: json["api-key"],
    message: json["message"],
    groupId: json["group_id"],

  );
}

class TranResponse{
  List<TransactionResponse>? transactionResponse;
  TranResponse({this.transactionResponse});
  TranResponse.fromJson(json) {
    List<dynamic> valuesExceptLast = json;
    transactionResponse = <TransactionResponse>[];
    for (var item in valuesExceptLast) {
      transactionResponse!.add(TransactionResponse.fromMap(item));
    }
  }
}

class TransactionResponse{
  var result, status, error, errorText;

  TransactionResponse({this.result, this.status, this.errorText, this.error});

  factory TransactionResponse.fromMap(Map<String, dynamic> json) => TransactionResponse(
    result: json["result"],
    status: json["status"],
    errorText: json["errorText"],
    error: json["error"],
  );
}
class PaymentData{
  var paymentUrl, paymentId, tranData, trackId;

  PaymentData({this.paymentUrl, this.paymentId, this.tranData, this.trackId});

  factory PaymentData.fromMap(Map<String, dynamic> json) => PaymentData(
    paymentUrl: json["paymentUrl"],
    paymentId: json["paymentId"],
    tranData: json["tranData"],
    trackId: json["trackId"],
  );
  Map<String, dynamic> toMap() {
    return {
      "paymentId": paymentId,
      "trackId":trackId,
      "paymentUrl": paymentUrl,
      "tranData": tranData,
    };
  }

}