import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/network/network_helper.dart';
import '../models/show-office_model.dart';

class OfficeRemoteDataSource {

  Future<List<OfficeModel>> fetchOffices() async {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
   // final token='3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';
    try {
      final response = await NetworkHelper().get(ApiConst.user_fetchAllOffices,
      headers: {
        'Authorization': 'Bearer $token',
      }
      );

      if (response.statusCode == 200) {
        final List offices = response.data['office'];
        return offices.map((json) => OfficeModel.fromJson(json)).toList();
      } else {
        throw Exception('فشل في تحميل المكاتب');
      }
    } catch (e) {
      throw Exception('خطأ أثناء جلب المكاتب: $e');
    }
  }
}
