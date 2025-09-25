import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:hall_gradition/modules/user/My-requests-CarOffice/presentation/controller/user-Message-CarOffice-controller.dart';

import '../../data/data_source/user-Message-CarOffice-datasource.dart';

class ViewMyRequestsUserBinding extends Bindings {
  @override
  void dependencies() {
    Dio dio = Dio();

    // إذا كنت بحاجة لتجاوز مشاكل HTTPS محليًا، يمكن إضافة:
    // dio.httpClientAdapter = ... (كما وضحت في الرد السابق)

    Get.put(MyRequestsUserBookingController(
      dataSource: BookingRemoteDataSource(dio: dio),
    ));
  }
}
