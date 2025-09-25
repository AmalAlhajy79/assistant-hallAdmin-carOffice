
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hall_gradition/modules/user/user-notification/data/user-notification-model.dart';

class NotificationRemoteDataSource {
  final String baseUrl;
  final String token;
  final Dio dio;

  NotificationRemoteDataSource({required this.baseUrl, required this.token})
      : dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    headers: {
      "Authorization": "Bearer $token",
      "Accept": "application/json",
      "Connection": "keep-alive",
    },
  ));

  Future<List<NotificationModel>> fetchNotifications() async {
    print("🌐 Fetching notifications from $baseUrl/notifications");

    try {
      final response = await dio.get('/notifications');
      print("📡 Status Code: ${response.statusCode}");
      print("📦 Body: ${response.data}");

      if (response.statusCode == 200) {
        final List<dynamic> list = response.data['data'] ?? [];
        return list.map((e) => NotificationModel.fromJson(e)).toList();
      } else {
        throw Exception(
          "Failed to load notifications: Status ${response.statusCode}, Body: ${response.data}",
        );
      }
    } on DioError catch (e) {
      throw Exception("Failed to load notifications: ${e.response?.statusCode}, ${e.response?.data}");
    }
  }

  Future<int> fetchUnreadCount() async {
    try {
      final response = await dio.get('/notifications/unreadCount');

      if (response.statusCode == 200) {
        return response.data['notifications'] ?? 0;
      } else {
        throw Exception("Failed with status: ${response.statusCode}");
      }
    } on DioError catch (e) {
      throw Exception("Failed to fetch unread count: ${e.response?.statusCode}, ${e.response?.data}");
    }
  }

  Future<void> markAsRead(int id) async {
    try {
      final response = await dio.put('/notifications/turnRead/$id');

      if (response.statusCode != 200) {
        throw Exception("Failed to mark notification as read");
      }
    } on DioError catch (e) {
      throw Exception("Failed to mark notification as read: ${e.response?.statusCode}, ${e.response?.data}");
    }
  }
}


// import 'dart:convert';
// import 'package:hall_gradition/modules/user/user-notification/data/user-notification-model.dart';
// import 'package:http/http.dart' as http;
//
// class NotificationRemoteDataSource {
//   final String baseUrl;
//   final String token;
//
//   NotificationRemoteDataSource({required this.baseUrl, required this.token});
//
//   Future<List<NotificationModel>> fetchNotifications() async {
//     print("🌐 Fetching notifications from $baseUrl/notifications");
//     print("🔑 Token: $token");
//
//     final response = await http.get(
//       Uri.parse('$baseUrl/notifications'),
//       headers: {
//         "Authorization": "Bearer $token",
//         "Accept": "application/json",
//         "Connection": "keep-alive",
//       },
//     );
//
//     print("📡 Status Code: ${response.statusCode}");
//     print("📦 Body: ${response.body}");
//
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final List<dynamic> list = data['data'] ?? [];
//       return list.map((e) => NotificationModel.fromJson(e)).toList();
//     } else {
//       throw Exception(
//         "Failed to load notifications: Status ${response.statusCode}, Body: ${response.body.substring(0, 200)}",
//       );
//     }
//   }
//
//
//   // Future<List<NotificationModel>> fetchNotifications() async {
//   //   final response = await http.get(
//   //     Uri.parse('$baseUrl/notifications'),
//   //     headers: {"Authorization": "Bearer $token"},
//   //   );
//   //
//   //   if (response.statusCode == 200) {
//   //     final data = jsonDecode(response.body);
//   //     final List<dynamic> list = data['data'];
//   //     return list.map((e) => NotificationModel.fromJson(e)).toList();
//   //   } else {
//   //     throw Exception("Failed to load notifications");
//   //   }
//   // }
//
//   Future<int> fetchUnreadCount() async {
//     final response = await http.get(
//       Uri.parse('$baseUrl/notifications/unreadCount'),
//       headers: {
//         "Authorization": "Bearer $token",
//         "Accept": "application/json",
//         "Connection": "keep-alive",
//       },
//     );
//
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       // تأكد من اسم الحقل من API (غيّره إذا مختلف)
//       return data['notifications'] ?? 0;
//     } else {
//       throw Exception("Failed with status: ${response.statusCode}");
//     }
//   }
//
//   Future<void> markAsRead(int id) async {
//     final response = await http.put(
//       Uri.parse('$baseUrl/notifications/turnRead/$id'),
//       headers: {
//         "Authorization": "Bearer $token",
//         "Accept": "application/json"
//       },
//     );
//
//     if (response.statusCode != 200) {
//       throw Exception("Failed to mark notification as read");
//     }
//   }
// }
