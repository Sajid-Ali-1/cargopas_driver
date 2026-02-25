class AddDocumentsRequest {
  String? truckMcDot;
  String? truckInsurance;
  String? truckW9Document;
  String? truckNoticeOfAssignment;

  AddDocumentsRequest(
      {this.truckMcDot,
        this.truckInsurance,
        this.truckW9Document,
        this.truckNoticeOfAssignment});

  AddDocumentsRequest.fromJson(Map<String, dynamic> json) {
    truckMcDot = json['vehicle_registration'];
    truckInsurance = json['git_insurance'];
    truckW9Document = json['proof_of_address'];
    truckNoticeOfAssignment = json['vehicle_inspection_report'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['vehicle_registration'] = truckMcDot;
    data['git_insurance'] = truckInsurance;
    data['proof_of_address'] = truckW9Document;
    data['vehicle_inspection_report'] = truckNoticeOfAssignment;
    return data;
  }
}
