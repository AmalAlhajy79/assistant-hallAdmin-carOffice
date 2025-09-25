
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/models/fetch-user-details-myBooking-model.dart';

import '../../../../../core/consts/api_const.dart';
import '../../../../../core/network/network_helper.dart';

class BookingApi {
  final Dio _dio = Dio();

  BookingApi() {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
//String token='3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';

    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  Future<Booking> getBookingDetails(int bookingId) async {
    final response = await _dio.get(ApiConst.baseUrl+'/Client/Booking/$bookingId');
    return Booking.fromJson(response.data[0]);
  }

  Future<dynamic> delete_booking(int id_Booking_request) async {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';

    final response = await NetworkHelper().reject(
      ApiConst.delete_booking(id_Booking_request),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        if (token.isNotEmpty) 'Authorization': 'Bearer $token',
      },
    );

    // تأكد من أن response.data عبارة عن JSON
    return response.data;
  }


  Future<dynamic> confirm_delete_booking(int bookingId) async {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';

    final response = await NetworkHelper().post(
      ApiConst.confirm_delete_booking(bookingId),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        if (token.isNotEmpty) 'Authorization': 'Bearer $token',
      },
      body: {'confirm_penalty': true},
    );

    return response.data;
  }



// Future<void> delete_booking(int id_Booking_request) async {
  //   final box = GetStorage();
  //   final token = box.read('api_token') ?? '';
  //  // String token='3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';
  //
  //   final response = await NetworkHelper().reject(
  //     ApiConst.delete_booking(id_Booking_request),headers: {
  //     'Content-Type': 'application/json',
  //     'Accept': 'application/json',
  //     'ngrok-skip-browser-warning': 'true',
  //     if (token.isNotEmpty) 'Authorization': 'Bearer $token',
  //   }
  //     // body: {
  //     // 'status': 'rejected',
  //     // },
  //   );
  //   if (response.statusCode == 200) {
  //     print('reject booking request succisfuly..');
  //   } else {
  //     print('error when reject booking request ..');
  //   }
  // }



  // Future<bool> confirmBooking(int bookingId) async {
  //
  //   try {
  //     final box = GetStorage();
  //     final token = box.read('api_token') ?? '';
  //   //  String token='3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';
  //     final response = await NetworkHelper().post(
  //         ApiConst.conferm_userBooking_afterPayment(bookingId),
  //         headers: {
  //     'Content-Type': 'application/json',
  //     'Accept': 'application/json',
  //     'ngrok-skip-browser-warning': 'true',
  //     if (token.isNotEmpty) 'Authorization': 'Bearer $token',
  //     }
  //     );
  //
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       print(response.data);
  //       print("success ,confermed succesfuly..");
  //       return true;
  //     } else {
  //       print('خطأ في التأكيد: ${response.statusCode}');
  //       return false;
  //     }
  //   } catch (e) {
  //     print('استثناء أثناء تأكيد الحجز: $e');
  //     return false;
  //   }
  // }
}
