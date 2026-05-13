// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_paid_tips_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPaidTipsResponseModel _$GetPaidTipsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetPaidTipsResponseModel(
      betTips: json['bet_tips'] == null
          ? null
          : BetTips.fromJson(json['bet_tips'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetPaidTipsResponseModelToJson(
        GetPaidTipsResponseModel instance) =>
    <String, dynamic>{
      'bet_tips': instance.betTips,
    };
