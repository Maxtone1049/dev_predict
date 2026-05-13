class Plan {
  final String id;
  final String name;
  final String tagline;
  final int price;
  final String currency;
  final int durationDays;
  final List<String> perks;
  final bool isPopular;
 
  const Plan({
    required this.id,
    required this.name,
    required this.tagline,
    required this.price,
    required this.currency,
    required this.durationDays,
    required this.perks,
    this.isPopular = false,
  });
 
  String get durationLabel => durationDays >= 365
      ? '${durationDays ~/ 365} year'
      : '$durationDays days';
 
  double get dailyRate => price / durationDays;
}


class PlanResModel {
    PlanResModel({
        required this.id,
        required this.name,
        required this.price,
        required this.currency,
        required this.duration,
    });

    final String? id;
    final String? name;
    final num? price;
    final String? currency;
    final String? duration;

    factory PlanResModel.fromJson(Map<String, dynamic> json){ 
        return PlanResModel(
            id: json["id"],
            name: json["name"],
            price: json["price"],
            currency: json["currency"],
            duration: json["duration"],
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "currency": currency,
        "duration": duration,
    };

}
