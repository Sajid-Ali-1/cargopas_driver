class GetWalletInfoResponse {
  bool? success;
  int? code;
  String? message;
  Body? body;

  GetWalletInfoResponse({this.success, this.code, this.message, this.body});

  GetWalletInfoResponse.fromJson(Map<String, dynamic> json) {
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
  int? balance;
  List<Transactions>? transactions;
  int? isBankAccount;

  Body({this.balance, this.transactions});

  Body.fromJson(Map<String, dynamic> json) {
    balance = json['balance'];
    isBankAccount = json['is_bankAccount'];
    if (json['transactions'] != null) {
      transactions = <Transactions>[];
      json['transactions'].forEach((v) {
        transactions!.add(Transactions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['balance'] = balance;
    data['isBankAccount'] = isBankAccount;
    if (transactions != null) {
      data['transactions'] = transactions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Transactions {
  int? id;
  int? amount;
  String? transactionId;
  int? status;
  String? createdAt;
  String? currencySymbol;

  Transactions(
      {this.id,
        this.amount,
        this.transactionId,
        this.status,
        this.createdAt,
        this.currencySymbol});

  Transactions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    amount = json['amount'];
    transactionId = json['transaction_id'];
    status = json['status'];
    createdAt = json['created_at'];
    currencySymbol = json['currency_symbol'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['amount'] = amount;
    data['transaction_id'] = transactionId;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['currency_symbol'] = currencySymbol;
    return data;
  }
}
