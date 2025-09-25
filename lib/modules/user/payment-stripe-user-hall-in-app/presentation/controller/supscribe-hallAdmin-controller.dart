import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:hall_gradition/modules/hall-admin/subsicribe-hall-in-app/data/models/supscribe-hallAdmin-model.dart';
import '../../data/data-source/supscribe-hallAdmin-data-source.dart';

class SubscriptionController extends GetxController {
  final SubscriptionDataSource dataSource;
  final PaymentAdminHallController paymentAdminHallController = Get.put(PaymentAdminHallController(PaymentAdminHallDataSource()));

  SubscriptionController(this.dataSource);

  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;
  Future<void> subscribeAndPay() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      printIP();

      final subscription = await dataSource.subscribeToHall();
      final clientSecret = subscription.clientSecret;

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

      // ✅ تأكيد الدفع عبر التابع
      await paymentAdminHallController.confirmPayment(paymentIntentId);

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

// Future<void> subscribeAndPay() async {
  //   try {
  //     isLoading.value = true;
  //     errorMessage.value = '';
  //     printIP();
  //
  //     // 👇 استدعاء الداتا سورس للحصول على client_secret من السيرفر
  //     final subscription = await dataSource.subscribeToHall();
  //
  //     final clientSecret = subscription.clientSecret;
  //
  //     print("Client Secret received: $clientSecret");
  //
  //     // ⚠️ تأكد أن clientSecret ليس فارغ
  //     if (clientSecret.isEmpty) {
  //       throw Exception("لم يتم استلام client_secret من السيرفر");
  //     }
  //
  //     print("Initializing Payment Sheet...");
  //     await Stripe.instance.initPaymentSheet(
  //       paymentSheetParameters: SetupPaymentSheetParameters(
  //         paymentIntentClientSecret: clientSecret,
  //         merchantDisplayName: 'Your App',
  //         style: ThemeMode.light,
  //         allowsDelayedPaymentMethods: true,
  //       ),
  //     );
  //
  //     print("Presenting Payment Sheet...");
  //     await Stripe.instance.presentPaymentSheet();
  //
  //     Get.snackbar("نجاح", "تم الدفع بنجاح 🎉", snackPosition: SnackPosition.BOTTOM);
  //
  //     // await paymentAdminHallController.confirmPayment(clientSecret);
  //     // Get.snackbar("نجاح", "تم تجديد اشتراكك في التطبيق 🎉", snackPosition: SnackPosition.BOTTOM);
  //
  //   } catch (e) {
  //     if (e is StripeException && e.error.localizedMessage == 'The payment flow has been canceled') {
  //       print('Payment canceled by the user');
  //     } else {
  //       print('Error during payment: $e');
  //     }
  //     print('فشل الدفع: ${e.toString()}');
  //     errorMessage.value = 'فشل الدفع: ${e.toString()}';
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
}

void printIP() async {
  for (var interface in await NetworkInterface.list()) {
    for (var addr in interface.addresses) {
      print('IP address: ${addr.address}');
    }
  }
}


class PaymentAdminHallController extends GetxController {
  final PaymentAdminHallDataSource dataSource;

  PaymentAdminHallController(this.dataSource);

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var hall = Rxn<HallModel>();

  Future<void> confirmPayment(String paymentIntentId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final result = await dataSource.confirmPayment(paymentIntentId);
      hall.value = result;
      Get.snackbar("نجاح", "تم تجديد الاشتراك بنجاح ✅");
    } catch (e) {
      errorMessage.value = e.toString();
      print(errorMessage.value);
      Get.snackbar("خطأ", errorMessage.value, snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
