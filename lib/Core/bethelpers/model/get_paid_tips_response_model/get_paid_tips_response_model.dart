import 'package:json_annotation/json_annotation.dart';

import 'bet_tips.dart';

part 'get_paid_tips_response_model.g.dart';

@JsonSerializable()
class GetPaidTipsResponseModel {
  @JsonKey(name: 'bet_tips')
  BetTips? betTips;

  GetPaidTipsResponseModel({this.betTips});

  factory GetPaidTipsResponseModel.fromJson(Map<String, dynamic> json) {
    return _$GetPaidTipsResponseModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GetPaidTipsResponseModelToJson(this);
}
