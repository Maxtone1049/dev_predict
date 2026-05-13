class RegisterModelEntity {
    RegisterModelEntity({
        required this.name,
        required this.email,
        required this.password,
        required this.phoneNumber,
    });

    final String? name;
    final String? email;
    final String? password;
    final String? phoneNumber;

    factory RegisterModelEntity.fromJson(Map<String, dynamic> json){ 
        return RegisterModelEntity(
            name: json["name"],
            email: json["email"],
            password: json["password"],
            phoneNumber: json["phoneNumber"],
        );
    }

    Map<String, dynamic> toJson() => {
        "name": name,
        "email": email,
        "password": password,
        "phoneNumber": phoneNumber,
    };

}
