// models/booking_model.dart
class UpdateBookingModel {
  final int id;
  final int userId;
  final int hallId;
  final String eventDate;
  final String from;
  final String to;
  final int guestCount;
  final String eventType;
  final String status;
  final bool paymentConfirmed;
  final String? additionalNotes;
  final String? condolenceAdditionalNotes;
  final String createdAt;
  final String updatedAt;

  UpdateBookingModel({
    required this.id,
    required this.userId,
    required this.hallId,
    required this.eventDate,
    required this.from,
    required this.to,
    required this.guestCount,
    required this.eventType,
    required this.status,
    required this.paymentConfirmed,
    required this.additionalNotes,
    required this.condolenceAdditionalNotes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UpdateBookingModel.fromJson(Map<String, dynamic> json) {
    return UpdateBookingModel(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      hallId: json['hall_id'] is int
          ? json['hall_id']
          : int.tryParse(json['hall_id'].toString()) ?? 0,
      eventDate: json['event_date'] as String,
      from: json['from'] as String,
      to: json['to'] as String,
      guestCount: json['guest_count'] is int
          ? json['guest_count']
          : int.tryParse(json['guest_count'].toString()) ?? 0,
      eventType: json['event_type'].toString(),
      status: json['status'].toString(),
      paymentConfirmed: json['payment_confirmed'] as bool,
      additionalNotes: json['additional_notes']?.toString(),
      condolenceAdditionalNotes: json['condolence_additional_notes']?.toString(),
      createdAt: json['created_at'].toString(),
      updatedAt: json['updated_at'].toString(),
    );
  }
}


// // models/booking_model.dart
// class UpdateBookingModel {
//   final int id;
//   final int userId;
//   final String hallId;
//   final String eventDate;
//   final String from;
//   final String to;
//   final int guestCount;
//   final String eventType;
//   final String status;
//   final bool paymentConfirmed;
//   final String? additionalNotes;
//   final String? condolenceAdditionalNotes;
//   final String createdAt;
//   final String updatedAt;
//
//   UpdateBookingModel({
//     required this.id,
//     required this.userId,
//     required this.hallId,
//     required this.eventDate,
//     required this.from,
//     required this.to,
//     required this.guestCount,
//     required this.eventType,
//     required this.status,
//     required this.paymentConfirmed,
//     required this.additionalNotes,
//     required this.condolenceAdditionalNotes,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory UpdateBookingModel.fromJson(Map<String, dynamic> json) {
//     return UpdateBookingModel(
//       id: json['id'],
//       userId: json['user_id'],
//       hallId: json['hall_id'],
//       eventDate: json['event_date'],
//       from: json['from'],
//       to: json['to'],
//       guestCount: json['guest_count'] is int
//           ? json['guest_count']
//           : int.tryParse(json['guest_count'].toString()) ?? 0,
//       eventType: json['event_type'],
//       status: json['status'],
//       paymentConfirmed: json['payment_confirmed'],
//       additionalNotes: json['additional_notes'],
//       condolenceAdditionalNotes: json['condolence_additional_notes'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//     );
//   }
// }
