import 'package:get/get.dart';

//import '../../../update-booking-hall-user/presentation/controller/update-booking-hall-user-controller.dart';
import 'booking-controller.dart';


class BookingUserBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(BookingUserController());
  }

}