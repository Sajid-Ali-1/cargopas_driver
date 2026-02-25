class DriverBonusRequestModel {
  String? startDate;
  String? endDate;

  DriverBonusRequestModel({this.startDate, this.endDate});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['start_date'] = startDate;
    data['end_date'] = endDate;
    return data;
  }
}
