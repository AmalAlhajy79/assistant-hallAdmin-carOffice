class OfferModel {
  final int offerVal;
  final String startOffer;
  final String endOffer;
  final HallModel hall;

  OfferModel({
    required this.offerVal,
    required this.startOffer,
    required this.endOffer,
    required this.hall,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      offerVal: json['offer'][0]['offer_val'],
      startOffer: json['offer'][0]['start_offer'],
      endOffer: json['offer'][0]['end_offer'],
      hall: HallModel.fromJson(json),
    );
  }
}

class HallModel {
  final String name;
  final String? hallImage;

  HallModel({
    required this.name,
    this.hallImage,
  });

  factory HallModel.fromJson(Map<String, dynamic> json) {
    return HallModel(
      name: json['name'] ?? '',
      hallImage: json['hall_image'],
    );
  }
}


