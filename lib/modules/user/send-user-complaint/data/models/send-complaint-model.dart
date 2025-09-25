class ReviewModel {
  final int userId;
  final String hallId;
  final String complaint;
  final String updatedAt;
  final String createdAt;
  final int id;

  ReviewModel({
    required this.userId,
    required this.hallId,
    required this.complaint,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      userId: json['user_id'],
      hallId: json['hall_id'].toString(),
      complaint: json['complaint'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'hall_id': hallId,
      'complaint': complaint,
    };
  }
}
