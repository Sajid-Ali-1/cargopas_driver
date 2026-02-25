class CancelLoadRequest {
  int? loadId;

  CancelLoadRequest({this.loadId});

  CancelLoadRequest.fromJson(Map<String, dynamic> json) {
    loadId = json['load_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['load_id'] = loadId;
    return data;
  }
}
