class SubscribePlanResModel {
  SubscribePlanResModel({
    required this.message,
    required this.paymentId,
    required this.payAddress,
    required this.payAmount,
    required this.payCurrency,
    required this.status,
  });

  final String? message;
  final String? paymentId;
  final String? payAddress;
  final num? payAmount;
  final String? payCurrency;
  final String? status;

  factory SubscribePlanResModel.fromJson(Map<String, dynamic> json) {
    return SubscribePlanResModel(
      message: json["message"],
      paymentId: json["payment_id"],
      payAddress: json["pay_address"],
      payAmount: json["pay_amount"],
      payCurrency: json["pay_currency"],
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() => {
        "message": message,
        "payment_id": paymentId,
        "pay_address": payAddress,
        "pay_amount": payAmount,
        "pay_currency": payCurrency,
        "status": status,
      };
}
