class GetAnalyticsResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  GetAnalyticsResponse({this.success, this.code, this.message, this.body});

  GetAnalyticsResponse.fromJson(Map<String, dynamic> json) {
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
  TotalEarnings? totalEarnings;
  TotalJobs? totalJobs;

  Body({this.totalEarnings, this.totalJobs});

  Body.fromJson(Map<String, dynamic> json) {
    totalEarnings = json['totalEarnings'] != null
        ? TotalEarnings.fromJson(json['totalEarnings'])
        : null;
    totalJobs = json['totalJobs'] != null
        ? TotalJobs.fromJson(json['totalJobs'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (totalEarnings != null) {
      data['totalEarnings'] = totalEarnings!.toJson();
    }
    if (totalJobs != null) {
      data['totalJobs'] = totalJobs!.toJson();
    }
    return data;
  }
}

class TotalEarnings {
  int? month;
  var totalEarnings;

  TotalEarnings({this.month, this.totalEarnings});

  TotalEarnings.fromJson(Map<String, dynamic> json) {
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

class TotalJobs {
  int? totalJobs;

  TotalJobs({this.totalJobs});

  TotalJobs.fromJson(Map<String, dynamic> json) {
    totalJobs = json['total_jobs'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_jobs'] = totalJobs;
    return data;
  }
}
