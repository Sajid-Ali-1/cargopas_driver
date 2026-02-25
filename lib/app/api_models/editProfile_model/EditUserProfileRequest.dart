class EditUserProfileRequest {
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? country_code;
  String? profile;
  String? companyName;
  String? companyRegisterLicense;
  String? business_registration;

  EditUserProfileRequest(
      {this.firstName, this.lastName, this.email, this.phone, this.profile, this.companyName, this.country_code,this.companyRegisterLicense,this.business_registration});

  EditUserProfileRequest.fromJson(Map<String, dynamic> json) {
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    country_code = json['country_code'];
    phone = json['phone'];
    companyName = json['company_name'];
    companyRegisterLicense = json['company_register_license'];
    business_registration = json['business_registration'];
    profile = json['profile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['country_code'] = country_code;
    data['email'] = email;
    data['company_name'] = companyName;
    data['company_register_license'] = companyRegisterLicense;
    data['business_registration'] = business_registration;
    data['phone'] = phone;
    data['profile'] = profile;
    return data;
  }
}
