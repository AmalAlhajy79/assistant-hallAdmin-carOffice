import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';

import '../../view-car-office-details/presentation/controller/car-office-controller.dart';
import '../../view-car-office/presentation/controller/car-office-controller.dart';
import 'bookingCar-model.dart';

class BookingCarRemoteDataSource {
  final Dio _dio;
  BookingCarRemoteDataSource(this._dio);

  final controllerOfficeDetails = Get.find<UserCarOfficeDetailsController>();
  final controllerOffice = Get.find<HomeUserCarOfficeController>();

  Future<void> sendBookingRequest(BookingCarModel model) async {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
    try {
      final response = await _dio.post(ApiConst.booking_car(controllerOfficeDetails.Id_Servise,controllerOffice.id_office),// خدمة عاليسار و عاليمين مكتب
       // url,
        data: model.toJson(),
        options: Options(
            headers:{
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        }),
      );
print(response.data);
      if (response.statusCode != 200) {
        throw Exception('Failed to send booking request');
      }
    } catch (e) {
      throw Exception('Error sending request: $e');
    }
  }
}


class BookingCarRepository {
  final BookingCarRemoteDataSource remote;

  BookingCarRepository(this.remote);

  Future<void> bookCar(BookingCarModel model) {
    return remote.sendBookingRequest(model);
  }
}
