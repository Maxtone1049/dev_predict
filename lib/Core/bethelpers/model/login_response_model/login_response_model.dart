class LoginResponseModel {
    LoginResponseModel({
        required this.token,
        required this.user,
    });

    final String? token;
    final User? user;

    factory LoginResponseModel.fromJson(Map<String, dynamic> json){ 
        return LoginResponseModel(
            token: json["token"],
            user: json["user"] == null ? null : User.fromJson(json["user"]),
        );
    }

}

class User {
    User({
        required this.id,
        required this.email,
        required this.isAdmin,
    });

    final String? id;
    final String? email;
    final bool? isAdmin;

    factory User.fromJson(Map<String, dynamic> json){ 
        return User(
            id: json["id"],
            email: json["email"],
            isAdmin: json["isAdmin"],
        );
    }

}
