import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import '../models/supscribe-hallAdmin-model.dart';
import 'package:http/http.dart' as http;
class SubscriptionDataSource {
  final Dio _dio = Dio();

  Future<StripeSubscriptionModel> subscribeToHall() async {
    const String url =ApiConst.baseUrl+'/stripe/hall-subscription'; //'http://192.168.43.31:8001/api/stripe/hall-subscription';
    //const String token ='1|GeX6n41bUXxUSJQVzqykdmHceEBnaifKTbyYEpmte929d8a0';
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

    if (response.statusCode == 200 && response.data['client_secret'] != null) {
      print('.............response.data[client_secret]');
      print(response.data['client_secret']);
      return StripeSubscriptionModel.fromJson(response.data);
    } else {
      throw Exception('فشل في جلب بيانات الاشتراك');
    }
  }
}

class PaymentAdminHallDataSource {
  final _baseUrl = ApiConst.baseUrl+'/stripe/payment-confirm';

  Future<HallModel> confirmPayment(String paymentIntentId) async {
    final box = GetStorage();
    final token = box.read('api_token');

    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'payment_intent_id': paymentIntentId}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return HallModel.fromJson(data['hall']);
    } else {
      throw Exception('فشل تأكيد الدفع: ${response.body}');
    }
  }
}