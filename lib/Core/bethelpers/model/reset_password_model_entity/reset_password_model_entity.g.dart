// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_password_model_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetPasswordModelEntity _$ResetPasswordModelEntityFromJson(
        Map<String, dynamic> json) =>
    ResetPasswordModelEntity(
      password: json['password'] as String?,
      passwordConfirmation: json['password_confirmation'] as String?,
      email: json['email'] as String?,
      token: json['token'] as String?,
    );

Map<String, dynamic> _$ResetPasswordModelEntityToJson(
        ResetPasswordModelEntity instance) =>
    <String, dynamic>{
      'password': instance.password,
      'password_confirmation': instance.passwordConfirmation,
      'email': instance.email,
      'token': instance.token,
    };
