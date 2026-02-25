class SafetyCheckResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  SafetyCheckResponse({this.success, this.code, this.message, this.body});

  SafetyCheckResponse.fromJson(Map<String, dynamic> json) {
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
  String? updatedAt;
  String? deletedAt;
  int? id;
  String? mileage;
  String? vehicleModel;
  String? dateInspected;
  String? lastDateOilChange;
  List<ItemChecklist>? itemChecklist;
  int? userId;

  Body(
      {this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.id,
        this.mileage,
        this.vehicleModel,
        this.dateInspected,
        this.lastDateOilChange,
        this.itemChecklist,
        this.userId});

  Body.fromJson(Map<String, dynamic> json) {
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    id = json['id'];
    mileage = json['mileage'];
    vehicleModel = json['vehicle_model'];
    dateInspected = json['date_inspected'];
    lastDateOilChange = json['last_date_oil_change'];
    if (json['item_checklist'] != null) {
      itemChecklist = <ItemChecklist>[];
      json['item_checklist'].forEach((v) {
        itemChecklist!.add(ItemChecklist.fromJson(v));
      });
    }
    userId = json['user_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    data['id'] = id;
    data['mileage'] = mileage;
    data['vehicle_model'] = vehicleModel;
    data['date_inspected'] = dateInspected;
    data['last_date_oil_change'] = lastDateOilChange;
    if (itemChecklist != null) {
      data['item_checklist'] =
          itemChecklist!.map((v) => v.toJson()).toList();
    }
    data['user_id'] = userId;
    return data;
  }
}

class ItemChecklist {
  String? name;
  String? status;
  String? actionRequired;

  ItemChecklist({this.name, this.status, this.actionRequired});

  ItemChecklist.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    status = json['status'];
    actionRequired = json['action_required'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['status'] = status;
    data['action_required'] = actionRequired;
    return data;
  }
}
