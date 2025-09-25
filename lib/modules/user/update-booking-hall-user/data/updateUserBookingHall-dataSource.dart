// data/booking_service.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/modules/user/update-booking-hall-user/data/updateUserBookingHall-model.dart';
import 'package:http/http.dart' as http;


class BookingService {
  final String baseUrl = ApiConst.baseUrl;
  final String token;

  BookingService({required this.token});

  Future<dynamic> updateBooking({
    required int bookingId,
    required String eventDate,
    required String eventType,
    required int guestCount,
  }) async {
    final url = Uri.parse('$baseUrl/Booking/bookings/$bookingId');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'event_date': eventDate,
        'event_type': eventType,
        'guest_count': guestCount,
      }),
    );

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);

      // الحالة 1: الاستجابة هي بيانات الحجز
      if (decoded is Map<String, dynamic> && decoded.containsKey("id")) {
        print('11111111111.........success');
        print(decoded);
        Get.snackbar("success",'success booking update.', //result.toString(),
            backgroundColor: AppColors.zayteFateh2,
            colorText: Colors.black87);
        return UpdateBookingModel.fromJson(decoded);
      }

      // الحالة 2: استجابة تحتوي على رسالة "original"
      if (decoded is Map<String, dynamic> && decoded.containsKey("original")) {
        print('22222222222222.....original message');
        Get.snackbar("original",decoded.toString(), //result.toString(),
            backgroundColor: Colors.greenAccent,
            colorText: Colors.black87);
        print(decoded);
        return decoded['original'];
      }

      return "استجابة غير متوقعة من السيرفر";
    } else {
      print('333333333............${response.body}');
      throw Exception('فشل التحديث: ${response.body}');
    }

  }
}
