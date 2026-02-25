
class IndividualSignUpResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  IndividualSignUpResponse({this.success, this.code, this.message, this.body});

  IndividualSignUpResponse.fromJson(Map<String, dynamic> json) {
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
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? currency_symbol;
  int? id;
  int? type;
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? password;
  String? profile;

  User(
      {this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.id,
        this.currency_symbol,
        this.type,
        this.firstName,
        this.lastName,
        this.email,
        this.phone,
        this.password,
        this.profile});

  User.fromJson(Map<String, dynamic> json) {
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    currency_symbol = json['currency_symbol'];
    deletedAt = json['deleted_at'];
    id = json['id'];
    type = json['type'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    phone = json['phone'];
    password = json['password'];
    profile = json['profile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['currency_symbol'] = currency_symbol;
    data['id'] = id;
    data['type'] = type;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['email'] = email;
    data['phone'] = phone;
    data['password'] = password;
    data['profile'] = profile;
    return data;
  }
}
