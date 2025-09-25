// bindings/booking_binding.dart
import 'package:get/get.dart';
import 'package:hall_gradition/modules/user/view-Mydatails-request-carOffice-forUser/presentation/controller/view-Mydatails-request-carOffice-controller.dart';

class BookingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ViewRequestCarOfficeController());
  }
}
