class AddBankRequest {
  String? businessName;
  String? bankName;
  String? accountNumber;

  AddBankRequest({this.businessName, this.bankName, this.accountNumber});

  AddBankRequest.fromJson(Map<String, dynamic> json) {
    businessName = json['business_name'];
    bankName = json['bank_name'];
    accountNumber = json['account_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['business_name'] = businessName;
    data['bank_name'] = bankName;
    data['account_number'] = accountNumber;
    return data;
  }
}
