import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import '../../../../../core/network/network_helper.dart';
import '../models/details-office-model.dart';

class OfficeDetailsDataSource {
 
  Future<OfficeDetails> getOfficeDetails(int officeId) async {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
    //final token ='3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';
    try {
      final response = await NetworkHelper().get(ApiConst.user_getOfficeDetails(officeId),
          headers: {
            'Authorization': 'Bearer $token',
          }
      );// /office/detailoffice/$officeId');
      final json = response.data['original'];
      return OfficeDetails.fromJson(json);
    } catch (e) {
      throw Exception('Failed to load office details: $e');
    }
  }
}
