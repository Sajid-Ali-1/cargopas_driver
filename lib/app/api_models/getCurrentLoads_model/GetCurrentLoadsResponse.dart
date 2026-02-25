class GetCurrentLoadsResponse {
  bool? success;
  int? code;
  String? message;
  List<Body>? body;

  GetCurrentLoadsResponse({this.success, this.code, this.message, this.body});

  GetCurrentLoadsResponse.fromJson(Map<String, dynamic> json) {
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
  int? userId;
  int? price;
  String? distance;
  String? time;
  String? pickupDate;
  String? pickupTime;
  String? pickupAddress;
  String? currencySymbol;
  String? dropAddress;
  int? isPaid;
  String? status;
  String? dropDate;
  String? dropTime;

  Body(
      {this.id,
        this.userId,
        this.price,
        this.distance,
        this.time,
        this.pickupDate,
        this.pickupTime,
        this.pickupAddress,
        this.currencySymbol,
        this.dropAddress,
        this.isPaid,
        this.status,
        this.dropDate,
        this.dropTime});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    price = json['price'];
    distance = json['distance'];
    time = json['time'];
    pickupDate = json['pickup_date'];
    pickupTime = json['pickup_time'];
    pickupAddress = json['pickup_address'];
    dropAddress = json['drop_address'];
    currencySymbol = json['currency_symbol'];
    isPaid = json['is_paid'];
    status = json['status'];
    dropDate = json['drop_date'];
    dropTime = json['drop_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['price'] = price;
    data['distance'] = distance;
    data['time'] = time;
    data['pickup_date'] = pickupDate;
    data['pickup_time'] = pickupTime;
    data['pickup_address'] = pickupAddress;
    data['drop_address'] = dropAddress;
    data['currency_symbol'] = currencySymbol;
    data['is_paid'] = isPaid;
    data['status'] = status;
    data['drop_date'] = dropDate;
    data['drop_time'] = dropTime;
    return data;
  }
}
