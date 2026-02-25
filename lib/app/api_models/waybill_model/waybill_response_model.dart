class WaybillResponseModel {
  final bool? success;
  final int? code;
  final String? message;
  final WaybillBody? body;

  WaybillResponseModel({
    this.success,
    this.code,
    this.message,
    this.body,
  });

  factory WaybillResponseModel.fromJson(Map<String, dynamic> json) {
    return WaybillResponseModel(
      success: json['success'],
      code: json['code'],
      message: json['message'],
      body: json['body'] != null ? WaybillBody.fromJson(json['body']) : null,
    );
  }
}

class WaybillBody {
  final String? waybillNumber;
  final String? bookingDate;
  final PickupDropDetails? pickupDetails;
  final PickupDropDetails? dropoffDetails;
  final ShipperDetails? shipperDetails;
  final CarrierDetails? carrierDetails;
  final List<CargoDetail>? cargoDetails;
  final Financials? financials;

  WaybillBody({
    this.waybillNumber,
    this.bookingDate,
    this.pickupDetails,
    this.dropoffDetails,
    this.shipperDetails,
    this.carrierDetails,
    this.cargoDetails,
    this.financials,
  });

  factory WaybillBody.fromJson(Map<String, dynamic> json) {
    return WaybillBody(
      waybillNumber: json['waybill_number'],
      bookingDate: json['booking_date'],
      pickupDetails: json['pickup_details'] != null
          ? PickupDropDetails.fromJson(json['pickup_details'])
          : null,
      dropoffDetails: json['dropoff_details'] != null
          ? PickupDropDetails.fromJson(json['dropoff_details'])
          : null,
      shipperDetails: json['shipper_details'] != null
          ? ShipperDetails.fromJson(json['shipper_details'])
          : null,
      carrierDetails: json['carrier_details'] != null
          ? CarrierDetails.fromJson(json['carrier_details'])
          : null,
      cargoDetails: json['cargo_details'] != null
          ? List<CargoDetail>.from(
              json['cargo_details'].map((x) => CargoDetail.fromJson(x)))
          : [],
      financials: json['financials'] != null
          ? Financials.fromJson(json['financials'])
          : null,
    );
  }
}

class PickupDropDetails {
  final String? address;
  final String? date;
  final String? time;

  PickupDropDetails({this.address, this.date, this.time});

  factory PickupDropDetails.fromJson(Map<String, dynamic> json) {
    return PickupDropDetails(
      address: json['address'],
      date: json['date'],
      time: json['time'],
    );
  }
}

class ShipperDetails {
  final String? name;
  final String? email;
  final String? phone;

  ShipperDetails({this.name, this.email, this.phone});

  factory ShipperDetails.fromJson(Map<String, dynamic> json) {
    return ShipperDetails(
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}

class CarrierDetails {
  final String? companyName;
  final String? driverName;
  final String? driverDlNumber;
  final String? truckNumber;
  final String? truckType;
  final String? truckCapacity;

  CarrierDetails({
    this.companyName,
    this.driverName,
    this.driverDlNumber,
    this.truckNumber,
    this.truckType,
    this.truckCapacity,
  });

  factory CarrierDetails.fromJson(Map<String, dynamic> json) {
    return CarrierDetails(
      companyName: json['company_name'],
      driverName: json['driver_name'],
      driverDlNumber: json['driver_dl_number'],
      truckNumber: json['truck_number'],
      truckType: json['truck_type'],
      truckCapacity: json['truck_capacity'],
    );
  }
}

class CargoDetail {
  final String? name;
  final String? type;
  final String? quantity;
  final String? weight;
  final Dimensions? dimensions;
  final bool? isHazardous;

  CargoDetail({
    this.name,
    this.type,
    this.quantity,
    this.weight,
    this.dimensions,
    this.isHazardous,
  });

  factory CargoDetail.fromJson(Map<String, dynamic> json) {
    return CargoDetail(
      name: json['name'],
      type: json['type'],
      quantity: json['quantity'],
      weight: json['weight'],
      dimensions: json['dimensions'] != null
          ? Dimensions.fromJson(json['dimensions'])
          : null,
      isHazardous: json['is_hazardous'],
    );
  }
}

class Dimensions {
  final String? length;
  final String? width;
  final String? height;

  Dimensions({this.length, this.width, this.height});

  factory Dimensions.fromJson(Map<String, dynamic> json) {
    return Dimensions(
      length: json['length'],
      width: json['width'],
      height: json['height'],
    );
  }
}

class Financials {
  final num? price;
  final String? currency;

  Financials({this.price, this.currency});

  factory Financials.fromJson(Map<String, dynamic> json) {
    return Financials(
      price: json['price'],
      currency: json['currency'],
    );
  }
}
