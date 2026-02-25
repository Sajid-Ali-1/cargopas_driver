class ForgotPasswordRequest {
  String? email;
  String? type;

  ForgotPasswordRequest({this.email,this.type});

  ForgotPasswordRequest.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    email = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['type'] = type;
    return data;
  }
}
