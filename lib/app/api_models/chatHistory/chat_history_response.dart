class ChatHistoryResponse {
  bool? success;
  int? code;
  String? message;
  List<Body>? body;

  ChatHistoryResponse({this.success, this.code, this.message, this.body});

  ChatHistoryResponse.fromJson(Map<String, dynamic> json) {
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
  Receiver? receiver;
  LastMessage? lastMessage;

  Body({this.receiver, this.lastMessage});

  Body.fromJson(Map<String, dynamic> json) {
    receiver = json['receiver'] != null
        ? Receiver.fromJson(json['receiver'])
        : null;
    lastMessage = json['lastMessage'] != null
        ? LastMessage.fromJson(json['lastMessage'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (receiver != null) {
      data['receiver'] = receiver!.toJson();
    }
    if (lastMessage != null) {
      data['lastMessage'] = lastMessage!.toJson();
    }
    return data;
  }
}

class Receiver {
  int? id;
  String? firstName;
  String? lastName;
  String? profile;
  int? isOnline;

  Receiver(
      {this.id, this.firstName, this.lastName, this.profile, this.isOnline});

  Receiver.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profile = json['profile'];
    isOnline = json['is_online'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['profile'] = profile;
    data['is_online'] = isOnline;
    return data;
  }
}

class LastMessage {
  int? id;
  int? unreadcount;
  String? createdAt;
  String? message;
  int? receiverId;
  int? chatRoom;

  LastMessage(
      {this.id,
        this.unreadcount,
        this.createdAt,
        this.message,
        this.receiverId,
        this.chatRoom});

  LastMessage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    unreadcount = json['unreadcount'];
    createdAt = json['created_at'];
    message = json['message'];
    receiverId = json['receiver_id'];
    chatRoom = json['chat_room'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['unreadcount'] = unreadcount;
    data['created_at'] = createdAt;
    data['message'] = message;
    data['receiver_id'] = receiverId;
    data['chat_room'] = chatRoom;
    return data;
  }
}
