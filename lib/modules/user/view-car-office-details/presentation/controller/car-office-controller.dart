import 'package:get/get.dart';

import '../../../view-car-office/presentation/controller/car-office-controller.dart';
import '../../data/data_source/details-office-dataSource.dart';
import '../../data/models/details-office-model.dart';


class UserCarOfficeDetailsController extends GetxController {
  var isLoading = true.obs;
  var officeDetails = Rxn<OfficeDetails>();
var typeCar='';
  var Id_Servise=0;

  final OfficeDetailsDataSource dataSource= OfficeDetailsDataSource();

  @override
  void onInit() {
    super.onInit();
    fetchOfficeDetails();
  }

  void fetchOfficeDetails() async {
    HomeUserCarOfficeController  homeUserCarOfficeController=Get.find<HomeUserCarOfficeController>();
    try {
      print('controller.id_office............hhh');
      print(homeUserCarOfficeController.id_office);
      isLoading.value = true;
      final result = await dataSource.getOfficeDetails(homeUserCarOfficeController.id_office);
      officeDetails.value = result;
    } catch (e) {
      print('Fetch error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
