class Hall {
  final int id;
  final String name;
  final String hallImage;
  final String location;
  final int capacity;
  final String contact;
  final String type;
  final List<String> events;
  final String status;
  final double? rate;

  Hall( {
    required this.id,
    required this.name,
    required this.hallImage,
    required this.location,
    required this.capacity,
    required this.contact,
    required this.type,
    required this.events,
    required this.status,
    this.rate,
  });

  factory Hall.fromJson(Map<String, dynamic> json) {
    return Hall(
      id: json['id'],
      name: json['name'],
      hallImage: json['hall_image'] ?? '',
      location: json['location'] ?? '',
      capacity: json['capacity'],
      contact: json['contact'] ?? '',
      type: json['type'] ?? '',
      events: List<String>.from(json['events'] ?? []),
      status: json['status'] ?? '',
      rate: json['rate'] != null
          ? double.tryParse(json['rate'].toString())
          : null,
    );
  }
}
