import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class BookingUserController extends GetxController {
  //calendar
  var currentDate = DateTime.now().obs;

  void nextMonth() {
    currentDate.value = DateTime(currentDate.value.year, currentDate.value.month + 1);
  }

  void previousMonth() {
    currentDate.value = DateTime(currentDate.value.year, currentDate.value.month - 1);
  }

  List<String> getDaysWithEmptySpaces() {
    List<String> days = [];
    int daysInMonth = DateTime(currentDate.value.year, currentDate.value.month + 1, 0).day;
    int startDay = DateTime(currentDate.value.year, currentDate.value.month, 1).weekday;

    // إضافة فراغات قبل أول يوم من الشهر
    for (int i = 0; i < startDay - 1; i++) {
      days.add('');
    }

    // إضافة الأيام الفعلية
    for (int i = 1; i <= daysInMonth; i++) {
      days.add(i.toString());
    }

    return days;
  }

//
  var selectedCircles = <int, bool>{}.obs;

  void toggleCircle(int index) {
    if (selectedCircles.containsKey(index)) {
      selectedCircles[index] = !selectedCircles[index]!;
    } else {
      selectedCircles[index] = true;
    }
  }
}