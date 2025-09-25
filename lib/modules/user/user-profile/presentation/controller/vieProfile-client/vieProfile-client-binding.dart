import 'package:get/get.dart';
import 'vieProfile-client-Controller.dart';

class ViewProfileUserBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(ViewProfileUserController());
  }

}