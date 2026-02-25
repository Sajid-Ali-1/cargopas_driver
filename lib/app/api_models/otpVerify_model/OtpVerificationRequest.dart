class OtpVerificationRequest {
  String? email;
  String? otp;

  OtpVerificationRequest({this.email, this.otp});

  OtpVerificationRequest.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['otp'] = otp;
    return data;
  }
}
