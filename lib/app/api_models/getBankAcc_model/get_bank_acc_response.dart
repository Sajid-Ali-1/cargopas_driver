class GetBankAccResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  GetBankAccResponse({this.success, this.code, this.message, this.body});

  GetBankAccResponse.fromJson(Map<String, dynamic> json) {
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
  int? id;
  String? businessName;
  String? bankName;
  String? accountNumber;

  Body({this.id, this.businessName, this.bankName, this.accountNumber});

  Body.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    businessName = json['business_name'];
    bankName = json['bank_name'];
    accountNumber = json['account_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['business_name'] = businessName;
    data['bank_name'] = bankName;
    data['account_number'] = accountNumber;
    return data;
  }
}
