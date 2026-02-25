class RespondToCounterRequest {
  final String action;
  final String? fareAmount;

  RespondToCounterRequest({required this.action, this.fareAmount});

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{'action': action};
    if (fareAmount != null) {
      data['fare_amount'] = fareAmount;
    }
    return data;
  }
}

enum RespondToCounterOfferAction { accept, reject, counter }

extension RespondToCounterOfferActionExtension on RespondToCounterOfferAction {
  String get value {
    switch (this) {
      case RespondToCounterOfferAction.accept:
        return 'accept';
      case RespondToCounterOfferAction.reject:
        return 'reject';
      case RespondToCounterOfferAction.counter:
        return 'counter';
    }
  }
}
