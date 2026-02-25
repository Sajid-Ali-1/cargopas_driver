class SafetyCheckRequest {
  String? mileage;
  String? vehicleModel;
  String? dateInspected;
  String? lastDateOilChange;
  List<ItemChecklist>? itemChecklist;

  SafetyCheckRequest(
      {this.mileage,
        this.vehicleModel,
        this.dateInspected,
        this.lastDateOilChange,
        this.itemChecklist});

  SafetyCheckRequest.fromJson(Map<String, dynamic> json) {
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mileage'] = mileage;
    data['vehicle_model'] = vehicleModel;
    data['date_inspected'] = dateInspected;
    data['last_date_oil_change'] = lastDateOilChange;
    if (itemChecklist != null) {
      data['item_checklist'] =
          itemChecklist!.map((v) => v.toJson()).toList();
    }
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
