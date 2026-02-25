class GetEarningsResponse {
  bool? success;
  int? code;
  String? message;
  List<Body>? body;

  GetEarningsResponse({this.success, this.code, this.message, this.body});

  GetEarningsResponse.fromJson(Map<String, dynamic> json) {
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
  int? month;
  var totalEarnings;

  Body({this.month, this.totalEarnings});

  Body.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    totalEarnings = json['total_earnings'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['month'] = month;
    data['total_earnings'] = totalEarnings;
    return data;
  }
}
