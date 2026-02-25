class CompanySignUpResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  CompanySignUpResponse({this.success, this.code, this.message, this.body});

  CompanySignUpResponse.fromJson(Map<String, dynamic> json) {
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
  String? firstName;
  String? lastName;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  int? id;
  int? type;
  String? email;
  String? phone;
  String? password;
  String? signUp_status;

  User(
      {this.firstName,
        this.lastName,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.id,
        this.signUp_status,
        this.type,
        this.email,
        this.phone,
        this.password});

  User.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    signUp_status = json['signUp_status'];
    deletedAt = json['deleted_at'];
    id = json['id'];
    type = json['type'];
    email = json['email'];
    phone = json['phone'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['id'] = id;
    data['type'] = type;
    data['email'] = email;
    data['phone'] = phone;
    data['signUp_status'] = signUp_status;
    data['password'] = password;
    return data;
  }
}
