class CompanyProfileResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  CompanyProfileResponse({this.success, this.code, this.message, this.body});

  CompanyProfileResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    code = json['code'];
    message = json['message'];
    body = json['body'] != null ? Body.fromJson(json['body']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['code'] = code;
    data['message'] = message;
    if (body != null) {
      data['body'] = body!.toJson();
    }
    return data;
  }
}

class Body {
  int? id;
  int? type;
  String? firstName;
  String? lastName;
  String? profile;
  String? country_code;
  String? email;
  int? status;
  int? is_approved;
  var total_earnings;
  var ratings;
  String? phone;
  String? password;
  int? companyId;
  int? truckId;
  int? deliveries;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? companyName;
  String? company_register_license;
  String? business_registration;

  Body(
      {this.id,
        this.type,
        this.firstName,
        this.lastName,
        this.profile,
        this.email,
        this.status,
        this.phone,
        this.total_earnings,
        this.ratings,
        this.deliveries,
        this.country_code,
        this.password,
        this.is_approved,
        this.companyId,
        this.truckId,
        this.createdAt,
        this.updatedAt,
        this.company_register_license,
        this.business_registration,
        this.deletedAt,
        this.companyName});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profile = json['profile'];
    email = json['email'];
    status = json['status'];
    ratings = json['ratings'];
    phone = json['phone'];
    total_earnings = json['total_earnings'];
    is_approved = json['is_approved'];
    deliveries = json['deliveries'];
    company_register_license = json['company_register_license'];
    business_registration = json['business_registration'];
    password = json['password'];
    country_code = json['country_code'];
    companyId = json['company_id'];
    truckId = json['truck_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    companyName = json['company_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['first_name'] = firstName;
    data['country_code'] = country_code;
    data['last_name'] = lastName;
    data['profile'] = profile;
    data['email'] = email;
    data['ratings'] = ratings;
    data['business_registration'] = business_registration;
    data['status'] = status;
    data['is_approved'] = is_approved;
    data['deliveries'] = deliveries;
    data['total_earnings'] = total_earnings;
    data['phone'] = phone;
    data['password'] = password;
    data['company_register_license'] = company_register_license;
    data['company_id'] = companyId;
    data['truck_id'] = truckId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['company_name'] = companyName;
    return data;
  }
}
