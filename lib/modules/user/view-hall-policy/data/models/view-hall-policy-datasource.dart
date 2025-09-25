class Policy {
  final int id;
  final String description;
  final int hallId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Policy({
    required this.id,
    required this.description,
    required this.hallId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Policy.fromJson(Map<String, dynamic> json) {
    return Policy(
      id: json['id'],
      description: json['description'],
      hallId: json['hall_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}

class PoliciesResponse {
  final String message;
  final List<Policy> polices;

  PoliciesResponse({
    required this.message,
    required this.polices,
  });

  factory PoliciesResponse.fromJson(Map<String, dynamic> json) {
    return PoliciesResponse(
      message: json['message'],
      polices: List<Policy>.from(json['polices'].map((x) => Policy.fromJson(x))),
    );
  }
}
