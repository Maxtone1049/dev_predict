class SubscribeTypeResModel {
    SubscribeTypeResModel({
        required this.isPremium,
        required this.plan,
        required this.expiresAt,
        required this.isExpired,
    });

    final bool? isPremium;
    final String? plan;
    final DateTime? expiresAt;
    final bool? isExpired;

    factory SubscribeTypeResModel.fromJson(Map<String, dynamic> json){ 
        return SubscribeTypeResModel(
            isPremium: json["isPremium"],
            plan: json["plan"],
            expiresAt: DateTime.tryParse(json["expiresAt"] ?? ""),
            isExpired: json["isExpired"],
        );
    }

    Map<String, dynamic> toJson() => {
        "isPremium": isPremium,
        "plan": plan,
        "expiresAt": expiresAt?.toIso8601String(),
        "isExpired": isExpired,
    };

}
