
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/network/network_helper.dart';

import '../models/user-view-inquiry-models.dart';
import 'package:dio/dio.dart';


class UserInquiryDataSource {
  final Dio dio=Dio();

  //final String token='3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';
  // final String baseUrl;

  // UserInquiryDataSource({
  //   // required this.dio,
  //   // required this.token,
  //   // required this.baseUrl,
  // });

  Future<void> sendInquiry({
    required String hallId,
    required String message,
  }) async {

    final box = GetStorage();
    final token = box.read('api_token') ?? '';

    final resp = await dio.post(
      ApiConst.sendUserInquiry_hall,//'$baseUrl/api/Client/inquiry',
      options: Options(headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      }),
      data: {
        'hall_id': hallId,
        'message': message,
      },
    );
    if (resp.statusCode != 201) {
      throw Exception('فشل إرسال الاستعلام (${resp.statusCode})');
    }
  }

  Future<List<Conversation>> fetchInquiries({
    required String hallId,
  }) async {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';

    final resp = await dio.get(
      ApiConst.view_userInquery(hallId.toString()),
      options: Options(headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      }),
    );
    if (resp.statusCode == 200) {
      final List data = resp.data as List;
      final List<Conversation> convs = [];
      for (var item in data) {
        final inquiryResp = InquiryResponse.fromJson(item);
        convs.addAll(inquiryResp.conversation);
      }
      return convs;
    } else {
      throw Exception('فشل جلب الاستعلامات (${resp.statusCode})');
    }
  }
}

// class UserInquiryDataSource {
//   final Dio dio;
//   final String token;
//   final String baseUrl;
//
//   UserInquiryDataSource({
//     required this.dio,
//     required this.token,
//     required this.baseUrl,
//   });
//
//   Future<void> sendInquiry({
//     required String hallId,
//     required String message,
//   }) async {
//     final resp = await dio.post(
//       '$baseUrl/api/Client/inquiry',
//       options: Options(headers: {
//         'Authorization': 'Bearer $token',
//         'Accept': 'application/json',
//       }),
//       data: {
//         'hall_id': hallId,
//         'message': message,
//       },
//     );
//     if (resp.statusCode != 201) {
//       throw Exception('فشل إرسال الاستعلام (${resp.statusCode})');
//     }
//   }
//
//   Future<List<Conversation>> fetchInquiries({
//     required String hallId,
//   }) async {
//     final resp = await dio.get(
//       '$baseUrl/api/Client/myInquiries/$hallId',
//       options: Options(headers: {
//         'Authorization': 'Bearer $token',
//         'Accept': 'application/json',
//       }),
//     );
//     if (resp.statusCode == 200) {
//       final List data = resp.data as List;
//       final List<Conversation> convs = [];
//       for (var item in data) {
//         final inquiryResp = InquiryResponse.fromJson(item);
//         convs.addAll(inquiryResp.conversation);
//       }
//       return convs;
//     } else {
//       throw Exception('فشل جلب الاستعلامات (${resp.statusCode})');
//     }
//   }
// }
