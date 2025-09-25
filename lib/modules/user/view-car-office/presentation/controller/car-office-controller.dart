import 'package:get/get.dart';

import '../../data/data-source/show-office-datasourse.dart';
import '../../data/models/show-office_model.dart';


class HomeUserCarOfficeController extends GetxController {
  var isLoading = true.obs;
  var officeList = <OfficeModel>[].obs;
var name_office='';
var location_office='';
var phone_office='';
  var id_office=0;
  final OfficeRemoteDataSource _dataSource = OfficeRemoteDataSource();

  @override
  void onInit() {
    fetchOffices();
    super.onInit();
  }

  Future<void> fetchOffices() async {
    try {
      isLoading(true);
      final offices = await _dataSource.fetchOffices();
      officeList.assignAll(offices);
    } catch (e) {
      Get.snackbar("خطأ", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
