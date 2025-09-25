class CarService {
  final String typeCar;
  final String carImage;

  CarService({required this.typeCar, required this.carImage});

  factory CarService.fromJson(Map<String, dynamic> json) {
    return CarService(
      typeCar: json['type_car'],
      carImage: json['car_image'],
    );
  }
}

class OfficeDetails {
  final String name;
  final String location;
  final String number;
  final List<CarService> services;

  OfficeDetails({
    required this.name,
    required this.location,
    required this.number,
    required this.services,
  });

  factory OfficeDetails.fromJson(Map<String, dynamic> json) {
    var servicesList = (json['services'] as List)
        .map((item) => CarService.fromJson(item))
        .toList();
    return OfficeDetails(
      name: json['name'],
      location: json['location'],
      number: json['number'],
      services: servicesList,
    );
  }
}
