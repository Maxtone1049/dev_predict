// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_model_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangePasswordModelEntity _$ChangePasswordModelEntityFromJson(
        Map<String, dynamic> json) =>
    ChangePasswordModelEntity(
      currentPassword: json['current_password'] as String?,
      newPassword: json['new_password'] as String?,
      newPasswordConfirmation: json['new_password_confirmation'] as String?,
    );

Map<String, dynamic> _$ChangePasswordModelEntityToJson(
        ChangePasswordModelEntity instance) =>
    <String, dynamic>{
      'current_password': instance.currentPassword,
      'new_password': instance.newPassword,
      'new_password_confirmation': instance.newPasswordConfirmation,
    };
