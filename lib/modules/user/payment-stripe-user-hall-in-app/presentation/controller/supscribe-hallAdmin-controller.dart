import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../../../fetch-user-MyBooking/data/data_source/fetch-userBooking-datasource.dart';
import '../../../fetch-user-MyBooking/presentation/controller/fetch-userBooking-controller.dart';
import '../../data/data-source/supscribe-hallAdmin-data-source.dart';
import '../../data/models/supscribe-hallAdmin-model.dart';

class PaymentStripeToBookingController extends GetxController {
  final PaymentStripeUserDataSource dataSource;
  final PaymentAdminHallController paymentAdminHallController = Get.put(PaymentAdminHallController(CheckPaymentStripeUserDataSource()));

  PaymentStripeToBookingController(this.dataSource);

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  Future<void> subscribeAndPay() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      printIP();

      final payment_UserToBookingHall = await dataSource.paymentUserToBookingHall();
      final clientSecret = payment_UserToBookingHall.clientSecret;

      print("Client Secret received: $clientSecret");

      if (clientSecret.isEmpty) {
        throw Exception("لم يتم استلام client_secret من السيرفر");
      }

      // ✅ استخراج payment_intent_id من client_secret
      final paymentIntentId = extractPaymentIntentId(clientSecret);
      print("Extracted PaymentIntent ID: $paymentIntentId");

      print("Initializing Payment Sheet...");
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Your App',
          style: ThemeMode.light,
          allowsDelayedPaymentMethods: true,
        ),
      );

      print("Presenting Payment Sheet...");
      await Stripe.instance.presentPaymentSheet();

      Get.snackbar("نجاح", "تم الدفع بنجاح 🎉", snackPosition: SnackPosition.BOTTOM);
      final FetchBookingUserHallController fetchBookingUserHallController = Get.put(FetchBookingUserHallController(Get.put<BookingDataSource>(BookingDataSource(Dio()))));

      // ✅ تأكيد الدفع عبر التابع
      await paymentAdminHallController.confirmPayment(paymentIntentId,fetchBookingUserHallController.Pub_Id_Booking_request);

    } catch (e) {
      if (e is StripeException && e.error.localizedMessage == 'The payment flow has been canceled') {
        print('Payment canceled by the user');
      } else {
        print('Error during payment: $e');
      }
      print('فشل الدفع: ${e.toString()}');
      errorMessage.value = 'فشل الدفع: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
  String extractPaymentIntentId(String clientSecret) {
    // clientSecret يكون على الشكل: pi_XXX_secret_YYY
    // نأخذ فقط الجزء الذي يبدأ بـ pi_
    final parts = clientSecret.split('_secret');
    if (parts.isNotEmpty) {
      return parts[0]; // pi_XXXXXXX
    } else {
      throw Exception("فشل استخراج payment_intent_id من client_secret");
    }
  }
}

void printIP() async {
  for (var interface in await NetworkInterface.list()) {
    for (var addr in interface.addresses) {
      print('IP address: ${addr.address}');
    }
  }
}


class PaymentAdminHallController extends GetxController {
  final CheckPaymentStripeUserDataSource dataSource;

  PaymentAdminHallController(this.dataSource);

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var hall = Rxn<HallModelPayment>();

  Future<void> confirmPayment(String paymentIntentId, int bookingId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final result = await dataSource.confirmPayment(paymentIntentId, bookingId);

      if (result is HallModelPayment) {
        hall.value = result;
        Get.snackbar("نجاح", "تم تأكيد الدفع ✅");
      } else {
        // رجع JSON فيه status و message
        Get.snackbar("تنبيه", result['message'] ?? 'خطأ في الدفع');
      }
    } catch (e) {
      errorMessage.value = e.toString();
      print(errorMessage.value);
      Get.snackbar("خطأ", errorMessage.value, snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

}
