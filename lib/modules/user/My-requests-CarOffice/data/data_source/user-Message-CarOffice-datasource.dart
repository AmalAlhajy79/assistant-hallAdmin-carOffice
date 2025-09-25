import 'package:dio/dio.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/modules/user/user-profile/presentation/controller/vieProfile-client/vieProfile-client-Controller.dart';

import '../../../../../core/consts/api_const.dart';
import '../../../view-car-office/presentation/controller/car-office-controller.dart';
import '../models/fetch-user-MyBooking-model.dart';

import 'package:dio/dio.dart';

class BookingRemoteDataSource {
  final Dio dio;

  BookingRemoteDataSource({required this.dio});
  HomeUserCarOfficeController  homeUserCarOfficeController=Get.find<HomeUserCarOfficeController>();
  final ViewProfileUserController controller = Get.put(ViewProfileUserController());
  Future<List<BookingModel>> fetchBookings() async {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
    //String token='3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';
    final user = controller.userProfile.value;
    final response = await dio.get(
      ApiConst.user_show_allRequest_from_carOffice(homeUserCarOfficeController.id_office,user!.id),//
      options: Options(headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      }),
    );

    final List data = response.data['original'];
    return data.map((json) => BookingModel.fromJson(json)).toList();
  }
}
