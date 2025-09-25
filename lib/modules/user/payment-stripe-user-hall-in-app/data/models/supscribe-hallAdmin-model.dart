class PaymentStripeUserModel {
  final String clientSecret;

  PaymentStripeUserModel({required this.clientSecret});

  factory PaymentStripeUserModel.fromJson(Map<String, dynamic> json) {
    return PaymentStripeUserModel(
      clientSecret: json['clientSecret'] ?? '',
    );
  }
}

class HallModelPayment {
  final int id;
  final String hallImage;
  final String name;
  final int ownerId;
  final String location;
  final int capacity;
  final String contact;
  final String type;
  final List<String> events;
  final String status;
  final String? subscriptionExpiresAt;

  HallModelPayment({
    required this.id,
    required this.hallImage,
    required this.name,
    required this.ownerId,
    required this.location,
    required this.capacity,
    required this.contact,
    required this.type,
    required this.events,
    required this.status,
    required this.subscriptionExpiresAt,
  });

  factory HallModelPayment.fromJson(Map<String, dynamic> json) {
    return HallModelPayment(
      id: json['id'],
      hallImage: json['hall_image'] ?? '',
      name: json['name'],
      ownerId: json['owner_id'],
      location: json['location'],
      capacity: json['capacity'],
      contact: json['contact'],
      type: json['type'],
      events: List<String>.from(json['events']),
      status: json['status'],
      subscriptionExpiresAt: json['subscription_expires_at'],
    );
  }
}
