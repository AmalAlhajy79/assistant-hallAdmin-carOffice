import 'package:flutter/material.dart';
import 'package:get/get.dart';


class BothJoysReHallController extends GetxController {
  //joys
  var isChecked_OpenBuffer_IWant = false
      .obs; // يستخدم Rx لتتبع حالة الـ checkbox
  var isChecked_Hospitality_TheHall = false.obs;
  var isChecked_Hospitality_External = false.obs;
  var isChecked_AradaBand_TheHall = false.obs;
  var isChecked_AradaBand_External = false.obs;
  var isChecked_TheCar_TheHall = false.obs;
  var isChecked_TheCar_External = false.obs;
  var isChecked_ChangeDacor_IWant = false.obs;
  var isChecked_Photography_TheHall = false.obs;
  var isChecked_Photography_External = false.obs;
  var isChecked_ProtectionForPhotography_IWant = false.obs;
  var isChecked_Promo_IWant = false.obs;

  //relieved
  var isChecked_Reader_External = false.obs;
  var isChecked_Reader_LoungeReader = false.obs;
  var isChecked_PhotographyRelieved_External = false.obs;
  var isChecked_PhotographyRelieved_HallPhotography = false.obs;


  //family song table
  var rows = <Map<String, String>>[].obs;

  void addRow() {
    rows.add({'name': '', 'song': ''});
  }

  void removeRow() {
    if (rows.isNotEmpty) {
      rows.removeLast();
    }
  }

  var showList = true.obs;
  var isJoysSelected = true.obs; // للتحكم في زر joys

  void showList1() {
    showList.value = true;
    isJoysSelected.value = true; // تعيين حالة زر joys
  }

  void showList2() {
    showList.value = false;
    isJoysSelected.value = false; // تعيين حالة زر relieved
  }

  //arada band joys
  var showListArada = true.obs;
  var isJoysAradaSelected = true.obs; // للتحكم في زر joys

  void showAradaList1() {
    showListArada.value = true;
    isJoysAradaSelected.value = true; // تعيين حالة زر joys
  }

  void showAradaList2() {
    showListArada.value = false;
    isJoysAradaSelected.value = false; // تعيين حالة زر relieved
  }

}