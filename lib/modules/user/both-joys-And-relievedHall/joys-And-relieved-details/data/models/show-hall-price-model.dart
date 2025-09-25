// models/hall_price_model.dart

class Price {
  final int id;
  final int hallId;
  final int guestCount;
  final String price;
  final String type;

  Price({
    required this.id,
    required this.hallId,
    required this.guestCount,
    required this.price,
    required this.type,
  });

  factory Price.fromJson(Map<String, dynamic> json) {
    return Price(
      id: json['id'],
      hallId: json['hall_id'],
      guestCount: json['guest_count'],
      price: json['price'],
      type: json['type'],
    );
  }
}

class HallPriceModel {
  final int hallId;
  final List<Price> prices;

  HallPriceModel({required this.hallId, required this.prices});

  factory HallPriceModel.fromJson(Map<String, dynamic> json) {
    var list = json['prices'] as List;
    List<Price> priceList = list.map((i) => Price.fromJson(i)).toList();

    return HallPriceModel(
      hallId: json['hall_id'],
      prices: priceList,
    );
  }
}
