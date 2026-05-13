class SubscribePlanModel {
    SubscribePlanModel({
        required this.plan,
    });

    final String? plan;

    factory SubscribePlanModel.fromJson(Map<String, dynamic> json){ 
        return SubscribePlanModel(
            plan: json["plan"],
        );
    }

    Map<String, dynamic> toJson() => {
        "plan": plan,
    };

}
