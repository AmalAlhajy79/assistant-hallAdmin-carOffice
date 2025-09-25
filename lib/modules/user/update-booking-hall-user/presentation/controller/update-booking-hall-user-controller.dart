// controllers/booking_user_controller.dart
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../../../fetch-user-MyBooking/data/data_source/fetch-userBooking-datasource.dart';
import '../../../fetch-user-MyBooking/presentation/controller/fetch-userBooking-controller.dart';
import '../../data/updateUserBookingHall-dataSource.dart';

class UpdateBookingUserController extends GetxController {
  var selectedDate = Rxn<DateTime>();
 // var status = ''.obs;
  var isLoading = false.obs;

  final Write_occasion_Controller = TextEditingController();
  final guestCount =TextEditingController(text: '100'); // 100.obs;
 //final bookingId = 6; //
  final FetchBookingUserHallController fetchBookingUserHallController = Get.put(FetchBookingUserHallController(Get.put<BookingDataSource>(BookingDataSource(Dio()))));


  late BookingService service;
  final box = GetStorage();
  @override
  void onInit() {
    final token = box.read('api_token') ?? '';
    super.onInit();
    service = BookingService(token: token);
  }

  Future<void> updateBooking() async {
    isLoading.value = true;
   // status.value = "true";
    try {
      await service.updateBooking(
        bookingId:fetchBookingUserHallController.Pub_Id_Booking_request,// bookingId,
        eventDate: selectedDate.value!.toIso8601String().split('T')[0],
        eventType: Write_occasion_Controller.text,
       guestCount: int.tryParse(guestCount.text) ?? 0,

    );
     // print('bbbbbbbbbbbb');
    //   if (result is UpdateBookingModel) {
    //     status.value = "true";
    //
    //   } else {
    //     status.value = "false";
    //     Get.snackbar("خطأ",'error1', //result.toString(),
    //         backgroundColor: Colors.redAccent,
    //         colorText: Colors.white);
    //   }
    } catch (e) {
      isLoading.value = false;
      //status.value = "false";
      print(e.toString());
      Get.snackbar("خطأ",e.toString(),// e.toString(),
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
