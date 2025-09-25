
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../../core/consts/api_const.dart';
import '../../../../../../core/network/network_helper.dart';
import '../models/vieProfile-hallAdmin-model.dart';
class ViewProfileHallAdminDataSource {
  final Dio _dio = Dio();

  ViewProfileHallAdminDataSource() {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
   //final token ='8|CcHEeRKU6Vrz3pcCMYTAOX4BXxdUR8NbxM46Iex124f057cc'; //GetStorage().read('api_token');

    //_dio.options.baseUrl = "http://192.168.43.31:8001/api/";
    _dio.options.headers = {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };
  }

  Future<UserProfile> fetchUserProfile() async {
    try {
      final response = await _dio.get(ApiConst.show_Profile);//"user/profile");

      if (response.statusCode == 200 &&
          response.data['status'] == 'success' &&
          response.data['data'] != null) {

        return UserProfile.fromJson(response.data['data']);
      } else {
        throw Exception('⚠️ Unexpected response: ${response.data}');
      }
    } catch (e) {
      print('❌ Error fetching user profile: $e');
      rethrow;
    }
  }
}
