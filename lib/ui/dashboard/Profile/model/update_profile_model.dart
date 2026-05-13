class UpdateProfileModel {
    UpdateProfileModel({
        required this.name,
        required this.email,
        required this.phoneNumber,
    });

    final String? name;
    final String? email;
    final String? phoneNumber;

    factory UpdateProfileModel.fromJson(Map<String, dynamic> json){ 
        return UpdateProfileModel(
            name: json["name"],
            email: json["email"],
            phoneNumber: json["phoneNumber"],
        );
    }

    Map<String, dynamic> toJson() => {
        "name": name,
        "email": email,
        "phoneNumber": phoneNumber,
    };

}
