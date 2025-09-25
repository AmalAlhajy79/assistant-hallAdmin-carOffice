import 'package:get/get.dart';
import 'package:hall_gradition/modules/user/send-request-to-booking-Car/presentation/controller/request-tobooking-car-controller.dart';

class BookingCarUserBinding extends Bindings {

  @override
  void dependencies() {
    Get.put<BookingCarUserController>(BookingCarUserController());
  }

}