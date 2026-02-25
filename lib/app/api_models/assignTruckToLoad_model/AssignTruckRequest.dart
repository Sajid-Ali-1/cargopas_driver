class AssignTruckRequest {
  String? loadId;
  String? truckId;

  AssignTruckRequest({this.loadId, this.truckId});

  AssignTruckRequest.fromJson(Map<String, dynamic> json) {
    loadId = json['load_id'];
    truckId = json['truck_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['load_id'] = loadId;
    data['truck_id'] = truckId;
    return data;
  }
}
