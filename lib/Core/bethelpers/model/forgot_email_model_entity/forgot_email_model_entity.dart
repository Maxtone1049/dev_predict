import 'package:json_annotation/json_annotation.dart';

part 'forgot_email_model_entity.g.dart';

@JsonSerializable()
class ForgotEmailModelEntity {
  String? email;

  ForgotEmailModelEntity({this.email});

  factory ForgotEmailModelEntity.fromJson(Map<String, dynamic> json) {
    return _$ForgotEmailModelEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ForgotEmailModelEntityToJson(this);
}
