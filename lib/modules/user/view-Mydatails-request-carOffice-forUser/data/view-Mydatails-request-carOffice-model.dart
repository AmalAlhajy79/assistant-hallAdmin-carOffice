// models/booking_model.dart
class BookingDetails {
  final String from;
  final String to;
  final String dateDay;
  final String time;
  final String carType;
  final int numCar;
  final String description;
  final int id;

  BookingDetails({
    required this.from,
    required this.to,
    required this.dateDay,
    required this.time,
    required this.carType,
    required this.numCar,
    required this.description,
    required this.id,
  });

  factory BookingDetails.fromJson(Map<String, dynamic> json) {
    return BookingDetails(
      from: json['from'],
      to: json['to'],
      dateDay: json['date_day'],
      time: json['time'],
      carType: json['car_type'],
      numCar: json['num_car'],
      description: json['description'],
      id: json['id'],
    );
  }
}

class ResponseItem {
  final String responseContent;
  final String responseDate;

  ResponseItem({required this.responseContent, required this.responseDate});

  factory ResponseItem.fromJson(Map<String, dynamic> json) {
    return ResponseItem(
      responseContent: json['response_content'],
      responseDate: json['response_date'],
    );
  }
}

class OfficeDetails {
  final String officeName;
  final String officeImage;
  final BookingDetails bookingDetails;
  final List<ResponseItem> responses;

  OfficeDetails({
    required this.officeName,
    required this.officeImage,
    required this.bookingDetails,
    required this.responses,
  });

  factory OfficeDetails.fromJson(Map<String, dynamic> json) {
    final data = json['original'];
    return OfficeDetails(
      officeName: data['office_name'],
      officeImage: data['office_image'],
      bookingDetails: BookingDetails.fromJson(data['booking_details']),
      responses: List<ResponseItem>.from(
        data['responses'].map((x) => ResponseItem.fromJson(x)),
      ),
    );
  }
}
