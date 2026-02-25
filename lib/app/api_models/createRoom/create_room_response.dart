class CreateRoomResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  CreateRoomResponse({this.success, this.code, this.message, this.body});

  CreateRoomResponse.fromJson(Map<String, dynamic> json) {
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
  String? createdAt;
  int? id;
  int? senderId;
  String? receiverId;

  Body({this.createdAt, this.id, this.senderId, this.receiverId});

  Body.fromJson(Map<String, dynamic> json) {
    createdAt = json['created_at'];
    id = json['id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['created_at'] = createdAt;
    data['id'] = id;
    data['sender_id'] = senderId;
    data['receiver_id'] = receiverId;
    return data;
  }
}
