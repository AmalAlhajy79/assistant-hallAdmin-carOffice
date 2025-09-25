import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class HomeUserController extends GetxController {
  var showList1Selected = true.obs;
  var showList2Selected = false.obs;
  var showList3Selected = false.obs;

  void showList1() {
    showList1Selected.value = true;
    showList2Selected.value = false;
    showList3Selected.value = false;
  }

  void showList2() {
    showList1Selected.value = false;
    showList2Selected.value = true;
    showList3Selected.value = false;
  }

  void showList3() {
    showList1Selected.value = false;
    showList2Selected.value = false;
    showList3Selected.value = true;
  }


}
