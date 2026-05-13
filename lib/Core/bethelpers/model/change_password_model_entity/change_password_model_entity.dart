import 'package:json_annotation/json_annotation.dart';

part 'change_password_model_entity.g.dart';

@JsonSerializable()
class ChangePasswordModelEntity {
  @JsonKey(name: 'current_password')
  String? currentPassword;
  @JsonKey(name: 'new_password')
  String? newPassword;
  @JsonKey(name: 'new_password_confirmation')
  String? newPasswordConfirmation;

  ChangePasswordModelEntity({
    this.currentPassword,
    this.newPassword,
    this.newPasswordConfirmation,
  });

  factory ChangePasswordModelEntity.fromJson(Map<String, dynamic> json) {
    return _$ChangePasswordModelEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ChangePasswordModelEntityToJson(this);
}
