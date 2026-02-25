class LoadConfirmationRequest {
  int? loadId;
  String? code;

  LoadConfirmationRequest({this.loadId, this.code});

  LoadConfirmationRequest.fromJson(Map<String, dynamic> json) {
    loadId = json['load_id'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['load_id'] = loadId;
    data['code'] = code;
    return data;
  }
}
