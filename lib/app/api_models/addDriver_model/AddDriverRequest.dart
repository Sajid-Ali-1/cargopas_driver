class AddDriverRequest {
  String? driverName;
  String? driverExperience;
  String? driverEmail;
  String? driverPassword;
  String? driverDlNumber;
  String? driverDlFrontImage;
  String? driverDlBackImage;
  String? phone;
  String? country_code;

  AddDriverRequest(
      {this.driverName,
        this.driverExperience,
        this.driverEmail,
        this.driverPassword,
        this.phone,
        this.country_code,
        this.driverDlNumber,
        this.driverDlFrontImage,
        this.driverDlBackImage});

  AddDriverRequest.fromJson(Map<String, dynamic> json) {
    driverName = json['driver_name'];
    driverExperience = json['driver_experience'];
    driverEmail = json['driver_email'];
    driverPassword = json['driver_password'];
    country_code = json['country_code'];
    phone = json['phone'];
    driverDlNumber = json['driver_dl_number'];
    driverDlFrontImage = json['driver_dl_front_image'];
    driverDlBackImage = json['driver_dl_back_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['driver_name'] = driverName;
    data['driver_experience'] = driverExperience;
    data['driver_email'] = driverEmail;
    data['driver_password'] = driverPassword;
    data['country_code'] = country_code;
    data['phone'] = phone;
    data['driver_dl_number'] = driverDlNumber;
    data['driver_dl_front_image'] = driverDlFrontImage;
    data['driver_dl_back_image'] = driverDlBackImage;
    return data;
  }
}
