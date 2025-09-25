import 'package:get/get.dart';
import 'package:hall_gradition/modules/user/view-hall-policy/presentation/controller/view-hallPolicy-controller.dart';


class PoliciesBinding extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut<PoliciesHallUserController>(() => PoliciesHallUserController());
  }

}