class UserProfile {
  final int id;
  final String name;
  final String email;
  final String location;
  final String number;
  final String photo;
  final String role;
  final bool isBlocked;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.location,
    required this.number,
    required this.photo,
    required this.role,
    required this.isBlocked,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      location: json['location'],
      number: json['number'],
      photo: json['photo'] ?? '',
      role: json['role'],
      isBlocked: json['is_blocked'] == 1,
    );
  }
}
