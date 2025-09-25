class BookingCarModel {
  final String from;
  final String to;
  final String carType;
  final String numCar;
  final String time;
  final String dateDay;
  final String description;
  // final int userId;
  // final String officeServiceId;

  BookingCarModel({
    required this.from,
    required this.to,
    required this.carType,
    required this.numCar,
    required this.time,
    required this.dateDay,
    required this.description,
    // required this.userId,
    // required this.officeServiceId,
  });

  Map<String, dynamic> toJson() {
    return {
      "from": from,
      "to": to,
      "car_type": carType,
      "num_car": numCar,
      "time": time,
      "date_day": dateDay,
      "description": description,
      // "user_id": userId,
      // "office_service_id": officeServiceId,
    };
  }
}
