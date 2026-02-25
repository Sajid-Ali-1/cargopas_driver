class EditDriverRequest {
  String? driverId;
  String? driverDlNumber;
  String? driverDlFrontImage;
  String? driverDlBackImage;
  String? firstName;
  String? lastName;
  String? driver_experience;
  String? phone;
  String? country_code;

  EditDriverRequest(
      {this.driverId,
        this.driverDlNumber,
        this.driver_experience,
        this.country_code,
        this.phone,
        this.lastName,
        this.firstName,
        this.driverDlFrontImage,
        this.driverDlBackImage});

  EditDriverRequest.fromJson(Map<String, dynamic> json) {
    driverId = json['driver_id'];
    firstName = json['first_name'];
    driver_experience = json['driver_experience'];
    country_code = json['country_code'];
    lastName = json['last_name'];
    driverDlNumber = json['driver_dl_number'];
    phone = json['phone'];
    driverDlFrontImage = json['driver_dl_front_image'];
    driverDlBackImage = json['driver_dl_back_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['driver_id'] = driverId;
    data['last_name'] = lastName;
    data['driver_experience'] = driver_experience;
    data['country_code'] = country_code;
    data['phone'] = phone;
    data['first_name'] = firstName;
    data['driver_dl_number'] = driverDlNumber;
    data['driver_dl_front_image'] = driverDlFrontImage;
    data['driver_dl_back_image'] = driverDlBackImage;
    return data;
  }
}
