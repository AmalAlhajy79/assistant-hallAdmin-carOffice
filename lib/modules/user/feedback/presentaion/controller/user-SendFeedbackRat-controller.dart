import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/data_source/Send-view-comment-user-dataSource.dart';
import '../../data/models/SendCommen-user-model.dart';
import '../../data/models/view-user-feddback-model.dart';

//================= Controller =================
class FeedbackController extends GetxController {
  final FeedbackRemoteDataSource dataSource = FeedbackRemoteDataSource();
  final TextEditingController commentController = TextEditingController();
  int rating_user=0;
  var isLoading = false.obs;
  var viewUserRating;
  int ratingUser = 0;
  var reviews = <Reviews>[].obs;

  Future<void> submitFeedback({
    required String hallId,
    required int rating,
    required String comment,
  }) async {
    isLoading.value = true;

    final feedback = SendFeedbackUserModel(
      message: 'Send Review',
      review: Review(
        hallId: hallId,
        rating: rating.toString(),
        comment: comment,
      ),
    );

    try {
      final response = await dataSource.sendUserReview(feedback);

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final message = jsonResponse['message'] ?? 'Feedback sent successfully';

        Get.defaultDialog(
          title: "Success",
          middleText: message,
          textConfirm: "OK",
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back();
          },
        );
      } else if (response.statusCode == 403) {
        Get.defaultDialog(
          title: "Rejected",
          middleText: "Comment was rejected due to using Bad Words",
          textConfirm: "OK",
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back();
          },
        );
      } else {
        Get.defaultDialog(
          title: "Error",
          middleText: "Failed to send feedback (${response.statusCode})",
          textConfirm: "OK",
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back();
          },
        );
      }
    } catch (e) {
      Get.defaultDialog(
        title: "Error..",
        middleText: "Error when sending comment",
        textConfirm: "OK",
        confirmTextColor: Colors.white,
        onConfirm: () {
          Get.back();
        },
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchReviews(String hallId) async {
    try {
      isLoading(true);
      final data = await dataSource.fetchReviews(hallId);
      reviews.assignAll(data.reviews);
    } finally {
      isLoading(false);
    }
  }
}

// class FeedbackController extends GetxController {
//   final FeedbackRemoteDataSource dataSource = FeedbackRemoteDataSource();
//   final TextEditingController commentController = TextEditingController();
//   int rating_user=0;
//   var isLoading = false.obs;
//   var viewUserRating;
//   Future<void> submitFeedback({
//     required String hallId,
//     required int rating,
//     required String comment,
//   }) async {
//     isLoading.value = true;
//
//     final feedback = SendFeedbackUserModel(
//       message: 'Send Review',
//       review: Review(
//         hallId: hallId,
//         rating: rating.toString(),
//         comment: comment,
//       ),
//     );
//
//     try {
//       final response = await dataSource.send_UserReview(feedback);
//
//       final message = response.message;
//
//       // 🔹 تقدر تختار تعرض SnackBar أو Dialog
//       // Get.snackbar(
//       //   "النتيجة",
//       //   message,
//       //   snackPosition: SnackPosition.TOP,
//       //   backgroundColor: Colors.green.shade600,
//       //   colorText: Colors.white,
//       // );
//
//       // أو إذا بتحب// Dialog
//       Get.defaultDialog(
//         title: "النتيجة",
//         middleText: message,
//         textConfirm: "موافق",
//         confirmTextColor: Colors.white,
//         onConfirm: () {
//           Get.back();
//         },
//       );
//
//       print('Success: $message');
//     } catch (e) {
//       final response = await dataSource.send_UserReview(feedback);
//
//       final message = response.message;
//       print('Error: Failed to send feedback');
//       Get.snackbar(
//         "Error",
//         "$message",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red.shade600,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//
//   // Future<void> submitFeedback({
//   //   required String hallId,
//   //   required int rating,
//   //   required String comment,
//   // }) async {
//   //   isLoading.value = true;
//   //
//   //   final feedback = SendFeedbackUserModel(
//   //     message: 'Send Review',
//   //     review: Review(
//   //       hallId: hallId,
//   //       rating: rating.toString(),
//   //       comment: comment,
//   //     ),
//   //   );
//   //
//   //   try {
//   //     await dataSource.send_UserReview(feedback);
//   //     print('Success ,Feedback sent successfully');
//   //     Get.snackbar('Success', 'Feedback sent successfully');
//   //   } catch (e) {
//   //     print('Error Failed to send feedback');
//   //     Get.snackbar('Error', 'Failed to send feedback');
//   //   } finally {
//   //     isLoading.value = false;
//   //   }
//   // }
//
//
//   var reviews = <Reviews>[].obs;
//
//
//   @override
//   void onInit() {
//     super.onInit();
//     //fetchReviews();
//   }
//
//   // تحميل التقييمات من الـ API
//   Future<void> fetchReviews(String hallId) async {
//     try {
//       isLoading(true);
//       final data = await dataSource.fetchReviews(hallId);
//       reviews.assignAll(data.reviews);  // إضافة التقييمات المحملة إلى الـ List
//     } finally {
//       isLoading(false);
//     }
//   }
//
// }
//

