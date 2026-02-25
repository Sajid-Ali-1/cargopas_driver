class LoadDetailResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  LoadDetailResponse({this.success, this.code, this.message, this.body});

  LoadDetailResponse.fromJson(Map<String, dynamic> json) {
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
  int? id;
  int? userId;
  int? price;
  String? distance;
  String? load_no;
  int? truck_id;
  int? driver_id;
  String? time;
  String? pickupDate;
  String? progress;
  String? pickupTime;
  String? pickupAddress;
  String? pickupLat;
  String? pickupLong;
  String? dropAddress;
  String? currencySymbol;
  String? dropLat;
  String? dropLong;
  String? drop_date;
  String? drop_time;
  int? isPaid;
  String? status;
  TruckDetails? truckDetails;
  BookedBy? bookedBy;
  List<CargoDetails>? cargoDetails;
  DriverDetails? driverDetails;

  Body(
      {this.id,
        this.userId,
        this.price,
        this.distance,
        this.load_no,
        this.time,
        this.pickupDate,
        this.progress,
        this.pickupTime,
        this.pickupAddress,
        this.truck_id,
        this.driver_id,
        this.drop_time,
        this.pickupLat,
        this.pickupLong,
        this.currencySymbol,
        this.dropAddress,
        this.dropLat,
        this.dropLong,
        this.isPaid,
        this.status,
        this.truckDetails,
        this.drop_date,
        this.bookedBy,
        this.cargoDetails,
        this.driverDetails});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    progress = json['progress'];
    load_no = json['load_no'];
    price = json['price'];
    distance = json['distance'];
    time = json['time'];
    truck_id = json['truck_id'];
    driver_id = json['driver_id'];
    drop_date = json['drop_date'];
    pickupDate = json['pickup_date'];
    pickupTime = json['pickup_time'];
    drop_time = json['drop_time'];
    currencySymbol = json['currency_symbol'];
    pickupAddress = json['pickup_address'];
    pickupLat = json['pickup_lat'];
    pickupLong = json['pickup_long'];
    dropAddress = json['drop_address'];
    dropLat = json['drop_lat'];
    dropLong = json['drop_long'];
    isPaid = json['is_paid'];
    status = json['status'];
    truckDetails = json['truck_details'] != null
        ? TruckDetails.fromJson(json['truck_details'])
        : null;
    bookedBy = json['booked_by'] != null
        ? BookedBy.fromJson(json['booked_by'])
        : null;
    if (json['cargo_details'] != null) {
      cargoDetails = <CargoDetails>[];
      json['cargo_details'].forEach((v) {
        cargoDetails!.add(CargoDetails.fromJson(v));
      });
    }
    driverDetails = json['driver_details'] != null
        ? DriverDetails.fromJson(json['driver_details'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['price'] = price;
    data['progress'] = progress;
    data['distance'] = distance;
    data['load_no'] = load_no;
    data['time'] = time;
    data['pickup_date'] = pickupDate;
    data['truck_id'] = truck_id;
    data['driver_id'] = driver_id;
    data['drop_date'] = drop_date;
    data['pickup_time'] = pickupTime;
    data['currency_symbol'] = currencySymbol;
    data['drop_time'] = drop_time;
    data['pickup_address'] = pickupAddress;
    data['pickup_lat'] = pickupLat;
    data['pickup_long'] = pickupLong;
    data['drop_address'] = dropAddress;
    data['drop_lat'] = dropLat;
    data['drop_long'] = dropLong;
    data['is_paid'] = isPaid;
    data['status'] = status;
    if (truckDetails != null) {
      data['truck_details'] = truckDetails!.toJson();
    }
    if (bookedBy != null) {
      data['booked_by'] = bookedBy!.toJson();
    }
    if (cargoDetails != null) {
      data['cargo_details'] =
          cargoDetails!.map((v) => v.toJson()).toList();
    }
    if (driverDetails != null) {
      data['driver_details'] = driverDetails!.toJson();
    }
    return data;
  }
}

class TruckDetails {
  int? id;
  String? truckNo;
  String? truckType;
  int? pricePerMile;

  TruckDetails({this.id, this.truckNo, this.truckType, this.pricePerMile});

  TruckDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    truckNo = json['truck_no'];
    truckType = json['truck_type'];
    pricePerMile = json['price_per_mile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['truck_no'] = truckNo;
    data['truck_type'] = truckType;
    data['price_per_mile'] = pricePerMile;
    return data;
  }
}

class BookedBy {
  int? id;
  String? firstName;
  String? lastName;
  String? profile;
  int? userChatRoomId;

  BookedBy({this.id, this.firstName, this.lastName, this.profile, this.userChatRoomId});

  BookedBy.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    userChatRoomId = json['user_chat_room_id'];
    lastName = json['last_name'];
    profile = json['profile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['user_chat_room_id'] = userChatRoomId;
    data['last_name'] = lastName;
    data['profile'] = profile;
    return data;
  }
}

class CargoDetails {
  int? id;
  int? cargoType;
  String? cargoName;
  String? cargoLength;
  String? cargoWidth;
  String? cargoDiameter;
  String? cargoHeight;
  String? cargoWeight;
  String? cargoQuantity;
  int? hazardous;
  CargoTypeDetail? cargoTypeDetail;

  CargoDetails(
      {this.id,
        this.cargoType,
        this.cargoName,
        this.cargoLength,
        this.cargoWidth,
        this.cargoDiameter,
        this.cargoHeight,
        this.cargoWeight,
        this.cargoQuantity,
        this.hazardous,
        this.cargoTypeDetail});

  CargoDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    cargoType = json['cargo_type'];
    cargoName = json['cargo_name'];
    cargoLength = json['cargo_length'];
    cargoWidth = json['cargo_width'];
    cargoDiameter = json['cargo_diameter'];
    cargoHeight = json['cargo_height'];
    cargoWeight = json['cargo_weight'];
    cargoQuantity = json['cargo_quantity'];
    hazardous = json['hazardous'];
    cargoTypeDetail = json['cargoType'] != null
        ? CargoTypeDetail.fromJson(json['cargoType'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['cargo_type'] = cargoType;
    data['cargo_name'] = cargoName;
    data['cargo_length'] = cargoLength;
    data['cargo_width'] = cargoWidth;
    data['cargo_diameter'] = cargoDiameter;
    data['cargo_height'] = cargoHeight;
    data['cargo_weight'] = cargoWeight;
    data['cargo_quantity'] = cargoQuantity;
    data['hazardous'] = hazardous;
    if (cargoTypeDetail != null) {
      data['cargoType'] = cargoTypeDetail!.toJson();
    }
    return data;
  }
}

class CargoTypeDetail {
  String? name;
  String? image;

  CargoTypeDetail({this.name, this.image});

  CargoTypeDetail.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['image'] = image;
    return data;
  }
}

class DriverDetails {
  int? id;
  int? type;
  String? firstName;
  String? lastName;
  String? profile;
  int? driverChatRoomId;
  DriverExperience? driverExperience;

  DriverDetails(
      {this.id,
        this.type,
        this.firstName,
        this.lastName,
        this.profile,
        this.driverChatRoomId,
        this.driverExperience});

  DriverDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profile = json['profile'];
    driverChatRoomId = json['driver_chat_room_id'];
    driverExperience = json['driver_experience'] != null
        ? DriverExperience.fromJson(json['driver_experience'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['driver_chat_room_id'] = driverChatRoomId;
    data['profile'] = profile;
    if (driverExperience != null) {
      data['driver_experience'] = driverExperience!.toJson();
    }
    return data;
  }
}

class DriverExperience {
  String? driverExperience;

  DriverExperience({this.driverExperience});

  DriverExperience.fromJson(Map<String, dynamic> json) {
    driverExperience = json['driver_experience'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['driver_experience'] = driverExperience;
    return data;
  }
}
