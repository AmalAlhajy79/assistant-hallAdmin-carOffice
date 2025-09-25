import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class BothDetailsJoysReHallController extends GetxController {
  var showListPhoto = true.obs;
  var isJoysSelected = true.obs; // للتحكم في زر joys

  void showListPhoto1() {
    showListPhoto.value = true;
    isJoysSelected.value = true; // تعيين حالة زر joys
  }

  void showListPhoto2() {
    showListPhoto.value = false;
    isJoysSelected.value = false; // تعيين حالة زر relieved
  }

  //video
  var showListVideo = true.obs;
  var isJoysSelectedVideo = true.obs; // للتحكم في زر joys

  void showListVideo1() {
    showListVideo.value = true;
    isJoysSelectedVideo.value = true; // تعيين حالة زر joys
  }

  void showListVideo2() {
    showListVideo.value = false;
    isJoysSelectedVideo.value = false; // تعيين حالة زر relieved
  }
}