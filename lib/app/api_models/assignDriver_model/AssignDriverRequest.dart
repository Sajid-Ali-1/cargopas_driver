class AssignDriverRequest {
  String? truckId;
  String? driverId;

  AssignDriverRequest({this.truckId, this.driverId});

  AssignDriverRequest.fromJson(Map<String, dynamic> json) {
    truckId = json['truck_id'];
    driverId = json['driver_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['truck_id'] = truckId;
    data['driver_id'] = driverId;
    return data;
  }
}
