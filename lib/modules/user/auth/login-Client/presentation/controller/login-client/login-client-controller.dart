import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../core/data_state/data_state.dart';
import '../../../../../../../core/handler/handler.dart';
import '../../../../../home-user/presentation/screens/homeScreen-user.dart';
import '../../../data/data_source/login-Client-data-source.dart';


class LoginClientController extends GetxController {

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  var isPasswordVisible = false.obs; // متغير مراقب باستخدام GetX

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value; // تبديل الحالة
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  DataState<void> _dataState = DataState<void>();

  DataStatus get status => _dataState.status;
  final dataSource = LoginHallAdminDataSource();
  void loginClient() async {
     await handle<void>(
            () =>
                dataSource.login_User(
                  email: emailController.text,
                password:passwordController.text,
            ));
     // التوجيه لواجهة المستخدم
     Get.toNamed(HomeUserScreen.name);

  }
  bool validateLoginClientFields() {
    if (
    emailController.text.isEmpty ||
        passwordController.text.isEmpty
    ) {
      Get.snackbar("Alert", "Please fill all fields");
      return false;
    }
    return true;
  }
  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }

}