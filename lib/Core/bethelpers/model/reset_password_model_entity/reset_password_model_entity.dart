import 'package:json_annotation/json_annotation.dart';

part 'reset_password_model_entity.g.dart';

@JsonSerializable()
class ResetPasswordModelEntity {
  String? password;
  @JsonKey(name: 'password_confirmation')
  String? passwordConfirmation;
  String? email;
  String? token;

  ResetPasswordModelEntity({
    this.password,
    this.passwordConfirmation,
    this.email,
    this.token,
  });

  factory ResetPasswordModelEntity.fromJson(Map<String, dynamic> json) {
    return _$ResetPasswordModelEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ResetPasswordModelEntityToJson(this);
}
