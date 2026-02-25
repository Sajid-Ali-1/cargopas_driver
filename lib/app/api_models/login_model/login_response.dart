class LoginResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  LoginResponse({this.success, this.code, this.message, this.body});

  LoginResponse.fromJson(Map<String, dynamic> json) {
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
  String? token;
  String? refreshToken;
  User? user;

  Body({this.token, this.refreshToken, this.user});

  Body.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    refreshToken = json['refresh_token'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    data['refresh_token'] = refreshToken;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  int? type;
  String? firstName;
  String? lastName;
  String? profile;
  String? currency_symbol;
  String? email;
  var status;
  String? phone;
  String? password;
  int? companyId;
  int? otp_verified;
  int? truckId;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  User(
      {this.id,
        this.type,
        this.firstName,
        this.lastName,
        this.profile,
        this.currency_symbol,
        this.email,
        this.status,
        this.phone,
        this.password,
        this.companyId,
        this.otp_verified,
        this.truckId,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profile = json['profile'];
    currency_symbol = json['currency_symbol'];
    email = json['email'];
    status = json['status'];
    phone = json['phone'];
    password = json['password'];
    companyId = json['company_id'];
    otp_verified = json['otp_verified'];
    truckId = json['truck_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['profile'] = profile;
    data['email'] = email;
    data['otp_verified'] = otp_verified;
    data['currency_symbol'] = currency_symbol;
    data['status'] = status;
    data['phone'] = phone;
    data['password'] = password;
    data['company_id'] = companyId;
    data['truck_id'] = truckId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
