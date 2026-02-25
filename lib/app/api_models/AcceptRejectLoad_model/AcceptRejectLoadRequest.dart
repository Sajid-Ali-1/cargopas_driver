class AcceptRejectLoadRequest {
  String? loadId;
  String? type;

  AcceptRejectLoadRequest({this.loadId, this.type});

  AcceptRejectLoadRequest.fromJson(Map<String, dynamic> json) {
    loadId = json['load_id'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['load_id'] = loadId;
    data['type'] = type;
    return data;
  }
}
