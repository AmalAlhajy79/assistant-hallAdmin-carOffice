class OfficeModel {
  final String name;
  final String photo;

  OfficeModel({required this.name, required this.photo});

  factory OfficeModel.fromJson(Map<String, dynamic> json) {
    return OfficeModel(
      name: json['name'] ?? '',
      photo: json['photo'] ?? '',
    );
  }
}
