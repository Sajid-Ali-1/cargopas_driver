class DeleteNotificationRequest {
  var notificationId;
  var deleteAll;

  DeleteNotificationRequest({this.notificationId, this.deleteAll});

  DeleteNotificationRequest.fromJson(Map<String, dynamic> json) {
    notificationId = json['notification_id'];
    deleteAll = json['delete_all'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['notification_id'] = notificationId;
    data['delete_all'] = deleteAll;
    return data;
  }
}
