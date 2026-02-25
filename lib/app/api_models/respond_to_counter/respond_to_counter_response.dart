class RespondToCounterResponse {
  bool? success;
  int? code;
  String? message;
  CounterBody? body;

  RespondToCounterResponse({this.success, this.code, this.message, this.body});

  RespondToCounterResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    code = json['code'];
    message = json['message'];
    body = json['body'] != null ? CounterBody.fromJson(json['body']) : null;
  }
}

class CounterBody {
  int? id;
  int? quoteId;
  int? userId;
  dynamic fareAmount;
  int? counterNumber;
  String? status;
  String? expiresAt;
  String? createdAt;

  CounterBody({
    this.id,
    this.quoteId,
    this.userId,
    this.fareAmount,
    this.counterNumber,
    this.status,
    this.expiresAt,
    this.createdAt,
  });

  CounterBody.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    quoteId = json['quote_id'];
    userId = json['user_id'];
    fareAmount = json['fare_amount'];
    counterNumber = json['counter_number'];
    status = json['status'];
    expiresAt = json['expires_at'];
    createdAt = json['created_at'];
  }
}
