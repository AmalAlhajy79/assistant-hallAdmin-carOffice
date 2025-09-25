class HallNearby {
  final int id;
  final String? hallImage;
  final String name;
  final int ownerId;
  final String location;
  final String status;
  final double similarity;

  HallNearby({
    required this.id,
    this.hallImage,
    required this.name,
    required this.ownerId,
    required this.location,
    // required this.capacity,
    // required this.contact,
    // required this.type,
    // required this.events,
    required this.status,
    required this.similarity,
  });

  factory HallNearby.fromJson(Map<String, dynamic> json) => HallNearby(
    id: json['id'],
    hallImage: json['hall_image'],
    name: json['name'],
    ownerId: json['owner_id'],
    location: json['location'],
    status: json['status'],
    similarity: (json['similarity'] as num).toDouble(),
  );
}
