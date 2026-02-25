class LoadProgressRequest {
  String? load_id;
  String? type;

  LoadProgressRequest({this.load_id, this.type});

  LoadProgressRequest.fromJson(Map<String, dynamic> json) {
    load_id = json['load_id'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['load_id'] = load_id;
    data['type'] = type;
    return data;
  }
}
