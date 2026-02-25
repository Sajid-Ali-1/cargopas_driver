class GetNotificationResponse {
  bool? success;
  int? code;
  String? message;
  List<Body>? body;

  GetNotificationResponse({this.success, this.code, this.message, this.body});

  GetNotificationResponse.fromJson(Map<String, dynamic> json) {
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
  int? senderId;
  String? senderName;
  String? message;
  int? bookingId;
  int? type;
  int? isRead;
  String? createdAt;

  Body(
      {this.id,
        this.senderId,
        this.senderName,
        this.message,
        this.bookingId,
        this.type,
        this.isRead,
        this.createdAt});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    senderId = json['sender_id'];
    senderName = json['sender_name'];
    message = json['message'];
    bookingId = json['booking_id'];
    type = json['type'];
    isRead = json['is_read'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['sender_id'] = senderId;
    data['sender_name'] = senderName;
    data['message'] = message;
    data['booking_id'] = bookingId;
    data['type'] = type;
    data['is_read'] = isRead;
    data['created_at'] = createdAt;
    return data;
  }
}
