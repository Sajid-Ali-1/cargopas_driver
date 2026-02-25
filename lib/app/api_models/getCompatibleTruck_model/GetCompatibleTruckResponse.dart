class GetCompatibleTruckResponse {
  bool? success;
  int? code;
  String? message;
  List<Body>? body;

  GetCompatibleTruckResponse(
      {this.success, this.code, this.message, this.body});

  GetCompatibleTruckResponse.fromJson(Map<String, dynamic> json) {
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
  int? truckUserId;
  String? truckNo;
  String? truckType;
  String? truckLength;
  String? truckWidth;
  String? truckHeight;
  String? truckCapacity;
  int? pricePerMile;
  List<TruckImages>? truckImages;


  Body(
      {this.id,
        this.truckUserId,
        this.truckNo,
        this.truckType,
        this.truckLength,
        this.truckWidth,
        this.truckHeight,
        this.truckCapacity,
        this.truckImages,
        this.pricePerMile});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    truckUserId = json['truck_user_id'];
    truckNo = json['truck_no'];
    truckType = json['truck_type'];
    truckLength = json['truck_length'];
    truckWidth = json['truck_width'];
    truckHeight = json['truck_height'];
    truckCapacity = json['truck_capacity'];
    pricePerMile = json['price_per_mile'];
    if (json['truck_images'] != null) {
      truckImages = <TruckImages>[];
      json['truck_images'].forEach((v) {
        truckImages!.add(TruckImages.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['truck_user_id'] = truckUserId;
    data['truck_no'] = truckNo;
    data['truck_type'] = truckType;
    data['truck_length'] = truckLength;
    data['truck_width'] = truckWidth;
    data['truck_height'] = truckHeight;
    data['truck_capacity'] = truckCapacity;
    data['price_per_mile'] = pricePerMile;
    if (truckImages != null) {
      data['truck_images'] = truckImages!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TruckImages {
  int? id;
  String? truckImage;

  TruckImages({this.id, this.truckImage});

  TruckImages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    truckImage = json['truck_image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['truck_image'] = truckImage;
    return data;
  }
}