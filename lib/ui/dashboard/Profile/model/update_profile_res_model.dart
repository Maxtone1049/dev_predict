class UpdateProfileResModel {
  UpdateProfileResModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.role,
    required this.isPremium,
    required this.subscriptionPlan,
    required this.subscriptionExpiresAt,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  final String? id;
  final String? name;
  final String? email;
  final String? phoneNumber;
  final String? role;
  final bool? isPremium;
  final String? subscriptionPlan;
  final DateTime? subscriptionExpiresAt;
  final bool? isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory UpdateProfileResModel.fromJson(Map<String, dynamic> json) {
    return UpdateProfileResModel(
      id: json["_id"],
      name: json["name"],
      email: json["email"],
      phoneNumber: json["phoneNumber"],
      role: json["role"],
      isPremium: json["isPremium"],
      subscriptionPlan: json["subscriptionPlan"],
      subscriptionExpiresAt:
          DateTime.tryParse(json["subscriptionExpiresAt"] ?? ""),
      isActive: json["isActive"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "email": email,
        "phoneNumber": phoneNumber,
        "role": role,
        "isPremium": isPremium,
        "subscriptionPlan": subscriptionPlan,
        "subscriptionExpiresAt": subscriptionExpiresAt?.toIso8601String(),
        "isActive": isActive,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
