import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/modules/user/inquiry/presentation/controller/user-inquiry-controller.dart';

import '../../data/data_source/user-inquirys-datasource.dart';

//true code now
class ChatUserBinding extends Bindings {

  @override
  void dependencies() {
    // Get.put(ChatUserController());
    Get.put(ChatUserController(
      dataSource: UserInquiryDataSource(),
    ));
  }

}