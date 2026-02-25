class PreferencesRequest {
  String? drivingStatus;
  String? is_driving_time;
  String? drivingStartTime;
  String? drivingEndTime;

  PreferencesRequest(
      {this.drivingStatus, this.drivingStartTime, this.drivingEndTime,this.is_driving_time});

  PreferencesRequest.fromJson(Map<String, dynamic> json) {
    drivingStatus = json['driving_status'];
    is_driving_time = json['is_driving_time'];
    drivingStartTime = json['driving_start_time'];
    drivingEndTime = json['driving_end_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['driving_status'] = drivingStatus;
    data['is_driving_time'] = is_driving_time;
    data['driving_start_time'] = drivingStartTime;
    data['driving_end_time'] = drivingEndTime;
    return data;
  }
}


