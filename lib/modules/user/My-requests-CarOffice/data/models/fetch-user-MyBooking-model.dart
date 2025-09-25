
class BookingModel {
  final String userName;
  final String userImage;
  final DateTime bookingDate;
  final int bookingId;

  BookingModel({
    required this.userName,
    required this.userImage,
    required this.bookingDate,
    required this.bookingId,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      userName: json['user_name'],
      userImage: json['user_image'],
      bookingDate: DateTime.parse(json['booking_date']),
      bookingId: json['booking_id'],
    );
  }
}