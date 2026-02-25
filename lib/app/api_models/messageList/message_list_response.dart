class MessageListResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  MessageListResponse({this.success, this.code, this.message, this.body});

  MessageListResponse.fromJson(Map<String, dynamic> json) {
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
  List<UpdatedChatMessages>? updatedChatMessages;
  int? status;

  Body({this.updatedChatMessages, this.status});

  Body.fromJson(Map<String, dynamic> json) {
    if (json['updatedChatMessages'] != null) {
      updatedChatMessages = <UpdatedChatMessages>[];
      json['updatedChatMessages'].forEach((v) {
        updatedChatMessages!.add(UpdatedChatMessages.fromJson(v));
      });
    }
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (updatedChatMessages != null) {
      data['updatedChatMessages'] =
          updatedChatMessages!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    return data;
  }
}

class UpdatedChatMessages {
  int? id;
  int? chatRoom;
  int? senderId;
  int? receiverId;
  String? message;
  int? messageType;
  int? isRead;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  UpdatedChatMessages(
      {this.id,
        this.chatRoom,
        this.senderId,
        this.receiverId,
        this.message,
        this.messageType,
        this.isRead,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  UpdatedChatMessages.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    chatRoom = json['chat_room'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    message = json['message'];
    messageType = json['message_type'];
    isRead = json['is_read'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['chat_room'] = chatRoom;
    data['sender_id'] = senderId;
    data['receiver_id'] = receiverId;
    data['message'] = message;
    data['message_type'] = messageType;
    data['is_read'] = isRead;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
