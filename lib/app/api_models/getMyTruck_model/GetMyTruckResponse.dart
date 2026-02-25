class GetMyTruckResponse {
  bool? success;
  int? code;
  String? message;
  List<Body>? body;

  GetMyTruckResponse({this.success, this.code, this.message, this.body});

  GetMyTruckResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    code = json['code'];
    message = json['message'];
    if (json['body'] != null) {
      body = <Body>[];
      json['body'].forEach((v) {
        body!.add(Body.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['code'] = code;
    data['message'] = message;
    if (body != null) {
      data['body'] = body!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Body {
  int? id;
  int? truckUserId;
  int? isApproved;
  String? truckNo;
  String? truckType;
  String? truckLength;
  String? truckWidth;
  String? truckHeight;
  String? truckCapacity;
  int? pricePerMile;
  String? truckMcDot;
  String? truckInsurance;
  String? truckW9Document;
  String? truckNoticeOfAssignment;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  DriverDetails? driverDetails;
  List<TruckImages>? truckImages;

  Body(
      {this.id,
        this.truckUserId,
        this.isApproved,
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
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.driverDetails,
        this.truckImages});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    truckUserId = json['truck_user_id'];
    truckNo = json['truck_no'];
    truckType = json['truck_type'];
    truckLength = json['truck_length'];
    truckWidth = json['truck_width'];
    truckHeight = json['truck_height'];
    truckCapacity = json['truck_capacity'];
    isApproved = json['is_approved'];
    pricePerMile = json['price_per_mile'];
    truckMcDot = json['vehicle_registration'];
    truckInsurance = json['git_insurance'];
    truckW9Document = json['proof_of_address'];
    truckNoticeOfAssignment = json['vehicle_inspection_report'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    driverDetails = json['driver_details'] != null
        ? DriverDetails.fromJson(json['driver_details'])
        : null;
    if (json['truck_images'] != null) {
      truckImages = <TruckImages>[];
      json['truck_images'].forEach((v) {
        truckImages!.add(TruckImages.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['truck_user_id'] = truckUserId;
    data['truck_no'] = truckNo;
    data['truck_type'] = truckType;
    data['truck_length'] = truckLength;
    data['truck_width'] = truckWidth;
    data['truck_height'] = truckHeight;
    data['is_approved'] = isApproved;
    data['truck_capacity'] = truckCapacity;
    data['price_per_mile'] = pricePerMile;
    data['vehicle_registration'] = truckMcDot;
    data['git_insurance'] = truckInsurance;
    data['proof_of_address'] = truckW9Document;
    data['vehicle_inspection_report'] = truckNoticeOfAssignment;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    if (driverDetails != null) {
      data['driver_details'] = driverDetails!.toJson();
    }
    if (truckImages != null) {
      data['truck_images'] = truckImages!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DriverDetails {
  int? id;
  String? firstName;
  String? lastName;
  String? profile;

  DriverDetails({this.id, this.firstName, this.lastName, this.profile});

  DriverDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profile = json['profile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['profile'] = profile;
    return data;
  }
}

class TruckImages {
  int? id;
  int? truckId;
  String? truckImage;

  TruckImages({this.id, this.truckId, this.truckImage});

  TruckImages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    truckId = json['truck_id'];
    truckImage = json['truck_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['truck_id'] = truckId;
    data['truck_image'] = truckImage;
    return data;
  }
}
