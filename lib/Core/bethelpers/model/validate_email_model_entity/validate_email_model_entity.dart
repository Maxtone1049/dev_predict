import 'package:json_annotation/json_annotation.dart';

part 'validate_email_model_entity.g.dart';

@JsonSerializable()
class ValidateEmailModelEntity {
  String? token;

  ValidateEmailModelEntity({this.token});

  factory ValidateEmailModelEntity.fromJson(Map<String, dynamic> json) {
    return _$ValidateEmailModelEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ValidateEmailModelEntityToJson(this);
}
