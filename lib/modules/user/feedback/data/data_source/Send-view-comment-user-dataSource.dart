
import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/network/network_helper.dart';

import 'package:http/http.dart' as http;
import '../models/SendCommen-user-model.dart';
import '../models/view-user-feddback-model.dart';
//================= Remote DataSource =================
class FeedbackRemoteDataSource {
  final box = GetStorage();

  Future<http.Response> sendUserReview(SendFeedbackUserModel feedback) async {
    try {
      final token = box.read('api_token') ?? '';

      final response = await http.post(
        Uri.parse(ApiConst.send_User_Review),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'hall_id': feedback.review.hallId,
          'rating': feedback.review.rating,
          'comment': feedback.review.comment,
        }),
      );

      return response;
    } catch (e) {
      print('Error sending review: $e');
      rethrow;
    }
  }

  Future<ViewFeedbackUserModel> fetchReviews(String hallId) async {
    try {
      final response =
      await http.get(Uri.parse(ApiConst.fetchUserReviews(hallId)));

      if (response.statusCode == 200) {
        return ViewFeedbackUserModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Failed to fetch reviews: ${response.statusCode}");
      }
    } catch (e) {
      print('Error fetching reviews: $e');
      rethrow;
    }
  }
}
