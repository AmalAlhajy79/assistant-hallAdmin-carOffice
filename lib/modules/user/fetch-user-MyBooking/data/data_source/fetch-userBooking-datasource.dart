// data/booking_data_source.dart

import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/models/fetch-user-MyBooking-model.dart';
class BookingDataSource {
  final Dio dio;

  BookingDataSource(this.dio);

  Future<List<Booking>> getBookings() async {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
  //  const token = '3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';

    final response = await dio.get(ApiConst.baseUrl+'/Client/myBookings',
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ),
    );

    if (response.statusCode == 200) {
      final data = response.data as List;
      return data.map((e) => Booking.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load bookings");
    }
  }
}

