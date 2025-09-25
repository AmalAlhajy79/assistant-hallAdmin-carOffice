import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';

class ComplaintDataSource {
  //final String token = '3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';

  late final Dio _dio;

  ComplaintDataSource() {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';

    _dio = Dio(
      BaseOptions(
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      ),
    );
  }

  Future<String> sendComplaint(int id, String complaint) async {
    final data = {
      'complaint': complaint,
    };

    try {
      final response = await _dio.post(
        ApiConst.send_user_complaint(id),
        data: data,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data['message'] ?? 'تم إرسال الشكوى بنجاح';
      } else {
        throw Exception('حدث خطأ أثناء إرسال الشكوى');
      }
    } catch (e) {
      throw Exception('فشل في الاتصال: $e');
    }
  }
}


// import 'package:dio/dio.dart';
// import 'package:hall_gradition/core/consts/api_const.dart';
//
// class ComplaintDataSource {
//   final String token='3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';
//
//   final Dio _dio = Dio(
//
//     BaseOptions(
//
//       //baseUrl: 'http://192.168.43.31:8001/api/Client',
//       headers: {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       },
//     ),
//   );
//
//   Future<String> sendComplaint(int id, String complaint) async {
//     final data = {
//       'complaint': complaint,
//     };
//
//     try {
//       // لو الAPI يستخدم PUT لتحديث الشكوى
//       final response = await _dio.post(
//         ApiConst.send_user_complaint(id),
//         //  '/complaint/$id',
//           data: data);
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         return response.data['message'] ?? 'تم إرسال الشكوى بنجاح';
//       } else {
//         throw Exception('حدث خطأ أثناء إرسال الشكوى');
//       }
//     } catch (e) {
//       throw Exception('فشل في الاتصال: $e');
//     }
//   }
// }
