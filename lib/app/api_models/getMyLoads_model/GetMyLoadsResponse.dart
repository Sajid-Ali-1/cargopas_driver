class GetMyLoadsResponse {
  bool? success;
  int? code;
  String? message;
  List<Body>? body;

  GetMyLoadsResponse({this.success, this.code, this.message, this.body});

  GetMyLoadsResponse.fromJson(Map<String, dynamic> json) {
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
  int? truckId;
  int? driverId;
  String? loadNo;
  int? price;
  String? distance;
  String? time;
  String? pickupDate;
  String? pickupTime;
  String? pickupAddress;
  String? dropAddress;
  int? isPaid;
  String? status;
  String? dropDate;
  String? dropTime;
  String? currencySymbol;
  String? currencyName;
  String? individualDriverName;
  String? individualDriverProfile;
  String? companyName;
  String? companyProfile;
  var ratings;
  TruckDetails? truckDetails;
  List<FareQuotesDetails>? fareQuotesDetails;

  Body({
    this.id,
    this.userId,
    this.truckId,
    this.driverId,
    this.loadNo,
    this.price,
    this.distance,
    this.time,
    this.pickupDate,
    this.pickupTime,
    this.pickupAddress,
    this.dropAddress,
    this.isPaid,
    this.status,
    this.dropDate,
    this.dropTime,
    this.currencySymbol,
    this.currencyName,
    this.individualDriverName,
    this.individualDriverProfile,
    this.companyName,
    this.companyProfile,
    this.ratings,
    this.truckDetails,
    this.fareQuotesDetails,
  });

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    truckId = json['truck_id'];
    driverId = json['driver_id'];
    loadNo = json['load_no'];
    price = json['price'];
    distance = json['distance'];
    time = json['time'];
    pickupDate = json['pickup_date'];
    pickupTime = json['pickup_time'];
    pickupAddress = json['pickup_address'];
    dropAddress = json['drop_address'];
    isPaid = json['is_paid'];
    status = json['status'];
    dropDate = json['drop_date'];
    dropTime = json['drop_time'];
    currencySymbol = json['currency_symbol'];
    currencyName = json['currency_name'];
    individualDriverName = json['individual_driver_name'];
    individualDriverProfile = json['individual_driver_profile'];
    companyName = json['company_name'];
    companyProfile = json['company_profile'];
    ratings = json['ratings'];

    truckDetails = json['truck_details'] != null
        ? TruckDetails.fromJson(json['truck_details'])
        : null;

    if (json['fare_quotes_details'] != null) {
      fareQuotesDetails = <FareQuotesDetails>[];
      json['fare_quotes_details'].forEach((v) {
        fareQuotesDetails!.add(FareQuotesDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['truck_id'] = truckId;
    data['driver_id'] = driverId;
    data['load_no'] = loadNo;
    data['price'] = price;
    data['distance'] = distance;
    data['time'] = time;
    data['pickup_date'] = pickupDate;
    data['pickup_time'] = pickupTime;
    data['pickup_address'] = pickupAddress;
    data['drop_address'] = dropAddress;
    data['is_paid'] = isPaid;
    data['status'] = status;
    data['drop_date'] = dropDate;
    data['drop_time'] = dropTime;
    data['currency_symbol'] = currencySymbol;
    data['currency_name'] = currencyName;
    data['individual_driver_name'] = individualDriverName;
    data['individual_driver_profile'] = individualDriverProfile;
    data['company_name'] = companyName;
    data['company_profile'] = companyProfile;
    data['ratings'] = ratings;

    if (truckDetails != null) {
      data['truck_details'] = truckDetails!.toJson();
    }
    if (fareQuotesDetails != null) {
      data['fare_quotes_details'] =
          fareQuotesDetails!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class TruckDetails {
  int? id;
  String? truckNo;

  TruckDetails({this.id, this.truckNo});

  TruckDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    truckNo = json['truck_no'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'truck_no': truckNo,
    };
  }
}

class FareQuotesDetails {
  int? id;
  int? originalFare;
  int? acceptedFare;
  String? status;
  List<CounterOffersDetails>? counterOffersDetails;

  FareQuotesDetails({
    this.id,
    this.originalFare,
    this.acceptedFare,
    this.status,
    this.counterOffersDetails,
  });

  FareQuotesDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    originalFare = json['original_fare'];
    acceptedFare = json['accepted_fare'];
    status = json['status'];
    if (json['counter_offers_details'] != null) {
      counterOffersDetails = <CounterOffersDetails>[];
      json['counter_offers_details'].forEach((v) {
        counterOffersDetails!.add(CounterOffersDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'original_fare': originalFare,
      'accepted_fare': acceptedFare,
      'status': status,
      'counter_offers_details':
          counterOffersDetails?.map((v) => v.toJson()).toList(),
    };
  }
}

class CounterOffersDetails {
  int? id;
  int? counterNumber;
  int? fareAmount;
  String? status;

  CounterOffersDetails({
    this.id,
    this.counterNumber,
    this.fareAmount,
    this.status,
  });

  CounterOffersDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    counterNumber = json['counter_number'];
    fareAmount = json['fare_amount'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'counter_number': counterNumber,
      'fare_amount': fareAmount,
      'status': status,
    };
  }
}
