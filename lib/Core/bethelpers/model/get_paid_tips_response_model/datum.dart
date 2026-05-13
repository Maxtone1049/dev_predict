import 'package:json_annotation/json_annotation.dart';

part 'datum.g.dart';

@JsonSerializable()
class Datum {
  int? id;
  @JsonKey(name: 'league_name')
  String? leagueName;
  @JsonKey(name: 'kickoff_time')
  String? kickoffTime;
  String? date;
  @JsonKey(name: 'away_team')
  String? awayTeam;
  @JsonKey(name: 'home_team')
  String? homeTeam;
  String? tip;
  String? odd;
  String? results;
  String? remark;
  String? status;
  @JsonKey(name: 'created_at')
  DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  DateTime? updatedAt;

  Datum({
    this.id,
    this.leagueName,
    this.kickoffTime,
    this.date,
    this.awayTeam,
    this.homeTeam,
    this.tip,
    this.odd,
    this.results,
    this.remark,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);

  Map<String, dynamic> toJson() => _$DatumToJson(this);
}
