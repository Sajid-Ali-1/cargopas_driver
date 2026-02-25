class EditTruckRequest {
  String? truckId;
  String? truckNo;
  String? truckType;
  String? truckLength;
  String? truckWidth;
  String? truckHeight;
  String? truckCapacity;
  String? pricePerMile;
  String? truckMcDot;
  String? truckInsurance;
  String? truckW9Document;
  String? truckNoticeOfAssignment;
  List<String>? truckImages;

  EditTruckRequest(
      {this.truckId,
        this.truckNo,
        this.truckType,
        this.truckLength,
        this.truckWidth,
        this.truckHeight,
        this.truckCapacity,
        this.pricePerMile,
        this.truckMcDot,
        this.truckInsurance,
        this.truckW9Document,
        this.truckNoticeOfAssignment,
        this.truckImages});

  EditTruckRequest.fromJson(Map<String, dynamic> json) {
    truckId = json['truck_id'];
    truckNo = json['truck_no'];
    truckType = json['truck_type'];
    truckLength = json['truck_length'];
    truckWidth = json['truck_width'];
    truckHeight = json['truck_height'];
    truckCapacity = json['truck_capacity'];
    pricePerMile = json['price_per_mile'];
    truckMcDot = json['vehicle_registration'];
    truckInsurance = json['git_insurance'];
    truckW9Document = json['proof_of_address'];
    truckNoticeOfAssignment = json['vehicle_inspection_report'];
    truckImages = json['truck_images'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['truck_id'] = truckId;
    data['truck_no'] = truckNo;
    data['truck_type'] = truckType;
    data['truck_length'] = truckLength;
    data['truck_width'] = truckWidth;
    data['truck_height'] = truckHeight;
    data['truck_capacity'] = truckCapacity;
    data['price_per_mile'] = pricePerMile;
    data['vehicle_registration'] = truckMcDot;
    data['git_insurance'] = truckInsurance;
    data['proof_of_address'] = truckW9Document;
    data['vehicle_inspection_report'] = truckNoticeOfAssignment;
    data['truck_images'] = truckImages;
    return data;
  }
}
