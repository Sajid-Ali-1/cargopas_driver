class DriverBonusResponseModel {
  final bool? success;
  final int? code;
  final String? message;
  final List<BonusBody> body;

  DriverBonusResponseModel({
    this.success,
    this.code,
    this.message,
    required this.body,
  });

  factory DriverBonusResponseModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return DriverBonusResponseModel(body: []);
    }

    final dynamic rawBody = json['body'];
    List<BonusBody> parsedBody = [];

    if (rawBody is List) {
      parsedBody = rawBody
          .map((item) => BonusBody.fromJson(item as Map<String, dynamic>?))
          .toList();
    } else if (rawBody is Map<String, dynamic>) {
      parsedBody = [BonusBody.fromJson(rawBody)];
    }

    return DriverBonusResponseModel(
      success: json['success'] as bool?,
      code: json['code'] as int?,
      message: json['message'] as String?,
      body: parsedBody,
    );
  }
}

class BonusBody {
  final int? driverId;
  final String? driverName;
  final double? totalDeliveries;
  final double? onTimePercentage;
  final double? noDamagePercentage;
  final double? hazardousPercentage;
  final double? hazardousDeliveries;
  final double? bonusAmount;
  final String? currencySymbol;

  BonusBody({
    this.driverId,
    this.driverName,
    this.totalDeliveries,
    this.onTimePercentage,
    this.noDamagePercentage,
    this.hazardousPercentage,
    this.hazardousDeliveries,
    this.bonusAmount,
    this.currencySymbol,
  });

  factory BonusBody.fromJson(Map<String, dynamic>? json) {
    if (json == null) return BonusBody();

    return BonusBody(
      driverId: json['driver_id'] as int?,
      driverName: json['driver_name'] as String?,
      totalDeliveries: (json['total_deliveries'] as num?)?.toDouble(),
      onTimePercentage: (json['on_time_percentage'] as num?)?.toDouble(),
      noDamagePercentage: (json['no_damage_percentage'] as num?)?.toDouble(),
      hazardousPercentage: (json['hazardous_percentage'] as num?)?.toDouble(),
      hazardousDeliveries: (json['hazardous_deliveries'] as num?)?.toDouble(),
      bonusAmount: (json['bonus_amount'] as num?)?.toDouble(),
      currencySymbol: json['currency_symbol'] as String?,
    );
  }
}
