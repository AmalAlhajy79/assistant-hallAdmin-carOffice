import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/screens/homeScreen-user.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

import '../../../../../../../../core/consts/app_colors.dart';


class RejesterUserControllerrr extends GetxController {
  var isLoading = false.obs;
  List<XFile> selectedImages = [];
  // داخل HallController
  final formKey = GlobalKey<FormState>();

  final NameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordConfController = TextEditingController();
  final locationController = TextEditingController();
  final numberController = TextEditingController();
  var isPasswordVisible = false.obs; // متغير مراقب باستخدام GetX

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value; // تبديل الحالة
  }

  var hallImage = ''.obs;
  var imagePaths = <String>[].obs;

  var selectedRole = ''.obs;
  String userName='';
  String userPhoto='';
  String userToken='';
  String userPhone='';
  String userRole='';
  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      hallImage.value = picked.path;
    }
  }


  void rejester_user() async {
    if (!formKey.currentState!.validate()) return;

    if (hallImage.value.isEmpty) {
      Get.snackbar("خطأ", "يرجى اختيار صورة للقاعة");
      return;
    }


    await uploadDataWithImage(
      hallImage.value,
    );
  }



  Future<void> uploadDataWithImage(String hallImagePath) async {
    isLoading.value = true;

    var request = http.MultipartRequest(
      'POST',
      Uri.parse(ApiConst.register),
    );
    request.headers['Accept'] =
    'application/json';


    // صورة رئيسية
    request.files.add(
        await http.MultipartFile.fromPath('photo', hallImagePath));


    print(NameController.text);
    print(emailController.text);
    print(passwordController.text);
    print(passwordConfController.text);
    print(locationController.text);
    print(numberController.text);
    print(hallImage.value);
    print(selectedRole);
    // البيانات المرسلة
    request.fields.addAll({
      'name': NameController.text,
      'email': emailController.text,
      'password': passwordController.text,
      'password_confirmation': passwordConfController.text,
      'location': locationController.text,
      'number':numberController.text,
      'role':'client'//selectedRole.value
    });

    // إرسال الطلب
    var response = await request.send();
    if (response.statusCode == 200 || response.statusCode == 201) {
      final responseBody = await response.stream.bytesToString();
      final data = json.decode(responseBody);

      // استخراج التوكين
      final String apiToken = data['user']['api_token'];
      print('Token: $apiToken');
      final String user_role=data['user']['role'];
      // استخراج توكين الجهاز من FirebaseMessaging
      final deviceToken = await FirebaseMessaging.instance.getToken();
      print("📱 Device Token: $deviceToken");
      // ابعت device_token للسيرفر مع توكين المستخدم بالهيدر
      await sendTokenToServer1(apiToken, deviceToken ?? "");



      print('role: $user_role');
      // تخزين التوكين باستخدام GetStorage
      final box = GetStorage();
      box.write('api_token', apiToken);
      box.write('role', user_role);


      if(data['user']['role']!=null){
        userRole=box.read('role');
        print('userRole: $userRole');
      }

      //قراءة البيانات
      userToken=box.read('api_token');

      print("true ....succese register...........");
      Get.snackbar('نجاح', 'تم رفع البيانات بنجاح');

      if(selectedRole.value=='client')
        Get.toNamed(HomeUserScreen.name);

    } else {
      print("error...in register.....");
      Get.snackbar('خطأ', 'فشل في رفع البيانات');
    }

  }
  // Dropdown lounge type
  var selectedValues = <String>{}.obs;

  void toggleValue(String value) {
    if (selectedValues.contains(value)) {
      selectedValues.remove(value);
    } else {
      selectedValues.add(value);
      selectedRole.value = value;
    }
  }

  bool isSelected(String value) {
    return selectedValues.contains(value);
  }

  bool hasSelectedValues() {
    return selectedValues.isNotEmpty;
  }

// colors change role and validation


// 🎨 لون العنوان حسب الدور
  Color getHeaderColor() {
    switch (selectedRole.value) {
      case 'client':
        return AppColors.zayteFateh;
      case 'owner':
        return AppColors.col6.withOpacity(0.9);
      case 'assistant':
        return Colors.deepPurpleAccent;
      case 'carSer':
        return Colors.yellowAccent.withOpacity(0.5);
      default:
        return AppColors.zayteFateh; // اللون الافتراضي
    }
  }

// 🎨 لون زر التسجيل
  Color getButtonColor() {
    switch (selectedRole.value) {
      case 'client':
        return AppColors.zayteGamiq;
      case 'owner':
        return AppColors.col6;
      case 'assistant':
        return Colors.deepPurple;
      case 'carSer':
        return Colors.yellow;
      default:
        return AppColors.zayteGamiq; // اللون الافتراضي
    }
  }
  bool validateFields() {
    if (NameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        passwordConfController.text.isEmpty ||
        locationController.text.isEmpty ||
        numberController.text.isEmpty ||
        selectedRole.value.isEmpty ||
        hallImage.value.isEmpty) {
      Get.snackbar("Alert", "Please fill all fields, choose a role, and select a photo");
      return false;
    }
    return true;
  }
  Future<void> sendTokenToServer1(String userToken, String deviceToken) async {
    final response = await http.post(
      Uri.parse("${ApiConst.baseUrl}/save-device-token"),
      headers: {
        "Authorization": "Bearer $userToken",
        "Accept": "application/json",
      },
      body: {
        "device_token": deviceToken,
      },
    );

    print("✅ Device Token Sent!");
    print(response.body);
  }

}
