class GetAllPredictionResModel {
  GetAllPredictionResModel({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.league,
    required this.prediction,
    required this.odds,
    required this.confidence,
    required this.isPremium,
    required this.status,
    required this.views,
    required this.sport,
    required this.startTime,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  final String? id;
  final String? homeTeam;
  final String? awayTeam;
  final String? league;
  final String? prediction;
  final num? odds;
  final int? confidence;
  final bool? isPremium;
  final String? status;
  final num? views;
  final String? sport;
  final DateTime? startTime;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final num? v;

  factory GetAllPredictionResModel.fromJson(Map<String, dynamic> json) {
    return GetAllPredictionResModel(
      id: json["_id"],
      homeTeam: json["homeTeam"],
      awayTeam: json["awayTeam"],
      league: json["league"],
      prediction: json["prediction"],
      odds: json["odds"],
      confidence: json["confidence"],
      isPremium: json["isPremium"],
      status: json["status"],
      views: json["views"],
      sport: json["sport"],
      startTime: DateTime.tryParse(json["startTime"] ?? ""),
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      v: json["__v"],
    );
  }

  static List<GetAllPredictionResModel> fromJsonList(List<dynamic> jsonList) =>
      jsonList
          .map((item) =>
              GetAllPredictionResModel.fromJson(item as Map<String, dynamic>))
          .toList();

  Map<String, dynamic> toJson() => {
        "_id": id,
        "homeTeam": homeTeam,
        "awayTeam": awayTeam,
        "league": league,
        "prediction": prediction,
        "odds": odds,
        "confidence": confidence,
        "isPremium": isPremium,
        "status": status,
        "views": views,
        "sport": sport,
        "startTime": startTime?.toIso8601String(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}
