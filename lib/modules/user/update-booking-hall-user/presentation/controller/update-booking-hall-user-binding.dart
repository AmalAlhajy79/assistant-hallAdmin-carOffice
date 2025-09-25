
import 'package:get/get.dart';
import 'package:hall_gradition/modules/user/update-booking-hall-user/presentation/controller/update-booking-hall-user-controller.dart';


class UpdateBookingUserBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UpdateBookingUserController());
  }
}
