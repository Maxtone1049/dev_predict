class PaymentStatusResModel {
    PaymentStatusResModel({
        required this.paymentId,
        required this.paymentStatus,
        required this.payAddress,
        required this.payAmount,
        required this.payCurrency,
    });

    final String? paymentId;
    final String? paymentStatus;
    final String? payAddress;
    final num? payAmount;
    final String? payCurrency;

    factory PaymentStatusResModel.fromJson(Map<String, dynamic> json){ 
        return PaymentStatusResModel(
            paymentId: json["payment_id"],
            paymentStatus: json["payment_status"],
            payAddress: json["pay_address"],
            payAmount: json["pay_amount"],
            payCurrency: json["pay_currency"],
        );
    }

    Map<String, dynamic> toJson() => {
        "payment_id": paymentId,
        "payment_status": paymentStatus,
        "pay_address": payAddress,
        "pay_amount": payAmount,
        "pay_currency": payCurrency,
    };

}
