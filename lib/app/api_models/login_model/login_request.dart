class LoginRequest {
  String? email;
  String? password;
  String? type;
  String? deviceToken;
  String? device_type;

  LoginRequest({this.email, this.password, this.type, this.deviceToken, this.device_type});

  LoginRequest.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    password = json['password'];
    type = json['type'];
    deviceToken = json['device_token'];
    device_type = json['device_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['password'] = password;
    data['type'] = type;
    data['device_token'] = deviceToken;
    data['device_type'] = device_type;
    return data;
  }
}
