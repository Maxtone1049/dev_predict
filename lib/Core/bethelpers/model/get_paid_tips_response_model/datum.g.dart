// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'datum.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Datum _$DatumFromJson(Map<String, dynamic> json) => Datum(
      id: (json['id'] as num?)?.toInt(),
      leagueName: json['league_name'] as String?,
      kickoffTime: json['kickoff_time'] as String?,
      date: json['date'] as String?,
      awayTeam: json['away_team'] as String?,
      homeTeam: json['home_team'] as String?,
      tip: json['tip'] as String?,
      odd: json['odd'] as String?,
      results: json['results'] as String?,
      remark: json['remark'] as String?,
      status: json['status'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$DatumToJson(Datum instance) => <String, dynamic>{
      'id': instance.id,
      'league_name': instance.leagueName,
      'kickoff_time': instance.kickoffTime,
      'date': instance.date,
      'away_team': instance.awayTeam,
      'home_team': instance.homeTeam,
      'tip': instance.tip,
      'odd': instance.odd,
      'results': instance.results,
      'remark': instance.remark,
      'status': instance.status,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
