class WithdrawPaymentRequest {
  String? amount;

  WithdrawPaymentRequest({this.amount});

  WithdrawPaymentRequest.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['amount'] = amount;
    return data;
  }
}
