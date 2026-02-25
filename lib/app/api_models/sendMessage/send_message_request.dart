class SendMessageRequest {
  int? chatRoom;
  String? message;
  int? messageType;

  SendMessageRequest({this.chatRoom, this.message, this.messageType});

  SendMessageRequest.fromJson(Map<String, dynamic> json) {
    chatRoom = json['chat_room'];
    message = json['message'];
    messageType = json['message_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['chat_room'] = chatRoom;
    data['message'] = message;
    data['message_type'] = messageType;
    return data;
  }
}
