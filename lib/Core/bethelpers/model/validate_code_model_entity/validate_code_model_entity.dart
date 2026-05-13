import 'package:json_annotation/json_annotation.dart';

part 'validate_code_model_entity.g.dart';

@JsonSerializable()
class ValidateCodeModelEntity {
  String? code;

  ValidateCodeModelEntity({this.code});

  factory ValidateCodeModelEntity.fromJson(Map<String, dynamic> json) {
    return _$ValidateCodeModelEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ValidateCodeModelEntityToJson(this);
}
