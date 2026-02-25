class CompanySignUpRequest {
  int? type;
  String? email;
  String? password;
  String? phone;
  String? companyName;
  String? companyRegisterLicense;
  String? business_registration;
  String? country_code;
  String? device_type;
  String? device_token;

  CompanySignUpRequest(
      {this.type,
        this.email,
        this.password,
        this.phone,
        this.companyName,
        this.country_code,
        this.device_token,
        this.device_type,
        this.business_registration,
        this.companyRegisterLicense});

  CompanySignUpRequest.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    email = json['email'];
    password = json['password'];
    phone = json['phone'];
    companyName = json['company_name'];
    device_type = json['device_type'];
    device_token = json['device_token'];
    country_code = json['country_code'];
    business_registration = json['business_registration'];
    companyRegisterLicense = json['company_register_license'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['email'] = email;
    data['password'] = password;
    data['phone'] = phone;
    data['company_name'] = companyName;
    data['device_token'] = device_token;
    data['device_type'] = device_type;
    data['country_code'] = country_code;
    data['business_registration'] = business_registration;
    data['company_register_license'] = companyRegisterLicense;
    return data;
  }
}
