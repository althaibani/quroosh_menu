class UrPayResponseModel{
  List<GenerateResponse>? generateResponse;
  UrPayResponseModel({this.generateResponse});
  factory UrPayResponseModel.fromMap(Map<String, dynamic> json) =>
      UrPayResponseModel(
    generateResponse: json['header'] != null ?
    List<GenerateResponse>.from(json['header'].map((x) => GenerateResponse.fromMap(x))) : null,
  );

}
class GenerateResponse{
  var requestId;
  List<StatusResponse>? status;
  GenerateResponse({this.requestId,this.status});
  factory GenerateResponse.fromMap(Map<String, dynamic> json) =>
      GenerateResponse(
        requestId: json["requestId"],
        status: json["status"],
      );
}
class StatusResponse{
  var code,description;
  StatusResponse({this.code,this.description});
  factory StatusResponse.fromMap(Map<String, dynamic> json) =>
      StatusResponse(
        code: json["code"],
        description: json["description"],
      );
}
