import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import '../../../fetch-user-MyBooking/data/data_source/fetch-userBooking-datasource.dart';
import '../../../fetch-user-MyBooking/presentation/controller/fetch-userBooking-controller.dart';
import '../models/supscribe-hallAdmin-model.dart';
import 'package:http/http.dart' as http;
class PaymentStripeUserDataSource {
  final Dio _dio = Dio();

  Future<PaymentStripeUserModel> paymentUserToBookingHall() async {
    final FetchBookingUserHallController fetchBookingUserHallController = Get.put(FetchBookingUserHallController(Get.put<BookingDataSource>(BookingDataSource(Dio()))));
     String url =ApiConst.baseUrl+'/stripe/pay_for_Booking/${fetchBookingUserHallController.Pub_Id_Booking_request}'; //'http://192.168.43.31:8001/api/stripe/hall-subscription';
    final box = GetStorage();
    String token=box.read('api_token');
    final response = await _dio.post(
      url,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ),
    );

    if (response.statusCode == 200 && response.data['clientSecret'] != null) {
      print('.............response.data[clientSecret]');
      print(response.data['clientSecret']);
      return PaymentStripeUserModel.fromJson(response.data);
    } else {
      throw Exception('فشل في جلب بيانات الاشتراك');
    }
  }
}

class CheckPaymentStripeUserDataSource {
  final _baseUrl = ApiConst.baseUrl + '/stripe/check-Booking_Payment';

  Future<dynamic> confirmPayment(String paymentIntentId, int bookingId) async {
    final box = GetStorage();
    final token = box.read('api_token');

    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'payment_intent_id': paymentIntentId,
        'booking_id': bookingId,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // إذا الدفع ناجح راح يرجع hall
      if (data['status'] == true && data['hall'] != null) {
        return HallModelPayment.fromJson(data['hall']);
      }

      // إذا الدفع لسا ما اكتمل أو فيه مشكلة
      return {
        'status': data['status'],
        'message': data['message'],
        'payment_status': data['payment_status'],
      };
    } else {
      throw Exception('فشل تأكيد الدفع: ${response.body}');
    }
  }
}
