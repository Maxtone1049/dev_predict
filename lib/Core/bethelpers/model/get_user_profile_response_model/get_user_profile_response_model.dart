class GetUserProfileResponseModel {
    GetUserProfileResponseModel({
        required this.id,
        required this.name,
        required this.email,
        required this.phoneNumber,
        required this.isPremium,
        required this.subscriptionPlan,
        required this.isActive,
        required this.createdAt,
        required this.updatedAt,
        required this.v,
    });

    final String? id;
    final String? name;
    final String? email;
    final String? phoneNumber;
    final bool? isPremium;
    final String? subscriptionPlan;
    final bool? isActive;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final num? v;

    factory GetUserProfileResponseModel.fromJson(Map<String, dynamic> json){ 
        return GetUserProfileResponseModel(
            id: json["_id"],
            name: json["name"],
            email: json["email"],
            phoneNumber: json["phoneNumber"],
            isPremium: json["isPremium"],
            subscriptionPlan: json["subscriptionPlan"],
            isActive: json["isActive"],
            createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
            updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
            v: json["__v"],
        );
    }

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "email": email,
        "phoneNumber": phoneNumber,
        "isPremium": isPremium,
        "subscriptionPlan": subscriptionPlan,
        "isActive": isActive,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
    };

}
