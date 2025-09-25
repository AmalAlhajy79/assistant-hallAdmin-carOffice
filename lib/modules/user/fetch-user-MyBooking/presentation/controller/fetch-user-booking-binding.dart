import 'package:get/get.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/data_source/fetch-userBooking-datasource.dart';
import 'fetch-userBooking-controller.dart';
// bindings/booking_binding.dart

import 'package:get/get.dart';
import 'package:dio/dio.dart';

class FetchBookingUserHallBinding extends Bindings {
  @override
  void dependencies() {
    // ربط Dio
    Get.lazyPut<Dio>(() => Dio());

    // ربط مصدر البيانات
    Get.lazyPut<BookingDataSource>(() => BookingDataSource(Get.find<Dio>()));

    // ربط الكونترولر
    Get.lazyPut<FetchBookingUserHallController>(() => FetchBookingUserHallController(Get.find<BookingDataSource>()));
  }
}
