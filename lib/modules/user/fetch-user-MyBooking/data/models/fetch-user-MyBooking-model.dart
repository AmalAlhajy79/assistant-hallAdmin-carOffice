
class Booking {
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
  final Hall hall;
  final Payment payment;
  final List<Service> services;
  final List<Song> songs;

  Booking({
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
    required this.hall,
    required this.payment,
    required this.services,
    required this.songs,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      userId: json['user_id'],
      hallId: json['hall_id'],
      eventDate: json['event_date'],
      from: json['from'],
      to: json['to'],
      guestCount: json['guest_count'],
      eventType: json['event_type'],
      status: json['status'],
      paymentConfirmed: json['payment_confirmed'],
      additionalNotes: json['additional_notes'],
      condolenceAdditionalNotes: json['condolence_additional_notes'],
      hall: Hall.fromJson(json['hall']),
      payment: Payment.fromJson(json['payment']),
      services: List<Service>.from(json['services'].map((s) => Service.fromJson(s))),
      songs: List<Song>.from(json['songs'].map((s) => Song.fromJson(s))),
    );
  }
}
class Hall {
  final int id;
  final String? hallImage;
  final String name;
  final String location;
  final int capacity;
  final String contact;
  final String type;
  final List<String> events;
  final String? status;
  final String? subscriptionExpiresAt;

  Hall({
    required this.id,
    required this.hallImage,
    required this.name,
    required this.location,
    required this.capacity,
    required this.contact,
    required this.type,
    required this.events,
    this.status,
    this.subscriptionExpiresAt,
  });

  factory Hall.fromJson(Map<String, dynamic> json) {
    return Hall(
      id: json['id'],
      hallImage: json['hall_image'],
      name: json['name'],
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

// class Hall {
//   final int id;
//   final String hallImage;
//   final String name;
//   final String location;
//   final int capacity;
//   final String contact;
//   final String type;
//   final List<String> events;
//
//   Hall({
//     required this.id,
//     required this.hallImage,
//     required this.name,
//     required this.location,
//     required this.capacity,
//     required this.contact,
//     required this.type,
//     required this.events,
//   });
//
//   factory Hall.fromJson(Map<String, dynamic> json) {
//     return Hall(
//       id: json['id'],
//       hallImage: json['hall_image'],
//       name: json['name'],
//       location: json['location'],
//       capacity: json['capacity'],
//       contact: json['contact'],
//       type: json['type'],
//       events: List<String>.from(json['events']),
//     );
//   }
// }

class Payment {
  final int id;
  final int userId;
  final int bookingId;
  final String amount;
  final String status;

  Payment({
    required this.id,
    required this.userId,
    required this.bookingId,
    required this.amount,
    required this.status,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'],
      userId: json['user_id'],
      bookingId: json['booking_id'],
      amount: json['amount'],
      status: json['status'],
    );
  }
}

class Service {
  final int id;
  final String serviceType;
  final bool fromHall;
  final String? details;

  Service({
    required this.id,
    required this.serviceType,
    required this.fromHall,
    this.details,
  });
  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      serviceType: json['service_type'],
      fromHall: (json['from_hall'] ?? 0) == 1,
      details: json['details'],
    );
  }

  // factory Service.fromJson(Map<String, dynamic> json) {
  //   return Service(
  //     id: json['id'],
  //     serviceType: json['service_type'],
  //     fromHall: json['from_hall'] == 1,
  //     details: json['details'],
  //   );
  // }
}

class Song {
  final int id;
  final String personName;
  final String songName;

  Song({
    required this.id,
    required this.personName,
    required this.songName,
  });

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      id: json['id'],
      personName: json['person_name'],
      songName: json['song_name'],
    );
  }
}

