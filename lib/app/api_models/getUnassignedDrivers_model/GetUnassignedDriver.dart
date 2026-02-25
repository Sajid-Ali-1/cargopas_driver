class GetUnassignedDrivers {
  bool? success;
  int? code;
  String? message;
  List<Body>? body;

  GetUnassignedDrivers({this.success, this.code, this.message, this.body});

  GetUnassignedDrivers.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    code = json['code'];
    message = json['message'];
    if (json['body'] != null) {
      body = <Body>[];
      json['body'].forEach((v) {
        body!.add(Body.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['code'] = code;
    data['message'] = message;
    if (body != null) {
      data['body'] = body!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Body {
  int? id;
  String? firstName;
  String? profile;
  String? driverExperience;

  Body({this.id, this.firstName, this.profile, this.driverExperience});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    profile = json['profile'];
    driverExperience = json['driver_experience'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['profile'] = profile;
    data['driver_experience'] = driverExperience;
    return data;
  }
}
