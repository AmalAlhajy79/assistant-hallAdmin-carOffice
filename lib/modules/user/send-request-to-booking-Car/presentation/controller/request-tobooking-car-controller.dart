import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';

import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/core_components/button.dart';

// class BookingCarUserController extends GetxController {
//   var selectedDate = Rx<DateTime?>(null);
//   var selectedTime = Rx<TimeOfDay?>(null);
//   var carType = RxString('Sedan');
//   var carCount = RxInt(1);
//   var pickupLocation = ''.obs;
//   var destination = ''.obs;
//
//   final TextEditingController pickupController = TextEditingController();
//   final TextEditingController destinationController = TextEditingController();
//   final TextEditingController addition_descriptionController = TextEditingController();
//
//
//   final List<String> carTypes = ['Sedan', 'SUV', 'Van'];
//
//   Future<void> sendRequest() async {
//     Get.defaultDialog(
//       title: "",
//       middleText: "Your request is pending",middleTextStyle: TextStyle(fontSize: 16),
//       confirm:Padding(
//         padding:  EdgeInsets.only(bottom: 4.w,top: 4.w),
//         child: ButtonScreen( title:'OK' ,
//           onTap: () { Get.back();},
//           height: 9.w,
//           weight: 18.w,
//           colorContainer: AppColors.zayteGamiq,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../view-car-office-details/presentation/controller/car-office-controller.dart';
import '../../data/bookingCar-data_source.dart';
import '../../data/bookingCar-model.dart';

class BookingCarUserController extends GetxController {
  final pickupController = TextEditingController();
  final destinationController = TextEditingController();
  final addition_descriptionController = TextEditingController();

  final selectedDate = Rxn<DateTime>();
  final selectedTime = Rxn<TimeOfDay>();

  //final carType = 'taxi'.obs;
 // final carTypes = ['taxi', 'bus', 'limousine'].obs;

  final carCount = 1.obs;

  late final BookingCarRepository repository;

  @override
  void onInit() {
    final remoteDataSource = BookingCarRemoteDataSource(Dio());
    repository = BookingCarRepository(remoteDataSource);
    super.onInit();
  }

  RxString pickupLocation = ''.obs;
  RxString destination = ''.obs;
  final userCarOfficeDetailsController = Get.find<UserCarOfficeDetailsController>();
  void sendRequest() async {
    if (selectedDate.value == null || selectedTime.value == null) {
      Get.snackbar("Error", "Please select date and time");
      return;
    }

    final time = selectedTime.value!;
    final date = selectedDate.value!;

    final bookingModel = BookingCarModel(
      from: pickupController.text.trim(),
      to: destinationController.text.trim(),
      carType:userCarOfficeDetailsController.typeCar, //carType.value,
      numCar: carCount.value.toString(),
      time: '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
      dateDay: '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
      description: addition_descriptionController.text.trim(),
      //userId: 11,
      //officeServiceId: '1',
    );

    try {
      await repository.bookCar(bookingModel);
      Get.snackbar("Success", "Booking request sent successfully");
    } catch (e) {
      Get.snackbar("Failed", "Failed to send booking request");
    }
  }
}
