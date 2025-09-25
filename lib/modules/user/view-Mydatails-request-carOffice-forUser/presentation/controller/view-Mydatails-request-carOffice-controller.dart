import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:hall_gradition/core/consts/api_const.dart';import 'package:hall_gradition/modules/user/My-requests-CarOffice/presentation/controller/user-Message-CarOffice-controller.dart';
import 'package:hall_gradition/modules/user/view-Mydatails-request-carOffice-forUser/data/view-Mydatails-request-carOffice-model.dart';
import 'package:intl/intl.dart';
import 'package:get_storage/get_storage.dart';

class ViewRequestCarOfficeController extends GetxController {
  var isLoading = true.obs;
  var officeDetails = Rxn<OfficeDetails>();


  late final Dio dio;

  final MyRequestsUserBookingController myRequestsUserBookingController = Get.find<MyRequestsUserBookingController>();

  @override
  void onInit() {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
   // final token = '3|8uXJfPsTxvOjzYiaObVo7qjTLhlIfHgIjjs1Gzkw943890ae';

    dio = Dio(BaseOptions(
      baseUrl:ApiConst.baseUrl,
      headers: {
        'Authorization': 'Bearer $token',
      },
    ));

    fetchBookingDetails(myRequestsUserBookingController.booking_request_Id);
    super.onInit();
  }

  Future<void> fetchBookingDetails(int booking_request_Id) async {
    try {
      isLoading.value = true;
      final response = await dio.get('/office/showdet/$booking_request_Id');//'/office/showdet/$id');ApiConst.user_view_myDetails_request(booking_request_Id))
      officeDetails.value = OfficeDetails.fromJson(response.data);
    } catch (e) {
      Get.snackbar("Error", "Failed to load data");
    } finally {
      isLoading.value = false;
    }
  }

  String formatTelegramStyleDate(String isoString) {
    try {
      final dateTime = DateTime.parse(isoString).toLocal();
      final formatter = DateFormat('d MMM yyyy, hh:mm a');
      return formatter.format(dateTime);
    } catch (e) {
      return isoString;
    }
  }
}

