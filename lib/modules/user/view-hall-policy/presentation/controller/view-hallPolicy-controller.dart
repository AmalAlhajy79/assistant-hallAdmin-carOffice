import 'package:get/get.dart';

import '../../../home-user/presentation/controller/home-user-controller.dart';
import '../../data/data_source/view-hallPolicy-dataSource.dart';
import '../../data/models/view-hall-policy-datasource.dart';

class PoliciesHallUserController extends GetxController {
  final PoliciesDataSource dataSource=PoliciesDataSource();


  var policies = <Policy>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPolicies();
  }
  HomeUserController homeUserController=Get.put(HomeUserController());
  Future<void> fetchPolicies() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final response = await dataSource.fetchPolicies(homeUserController.hallId_pub);//1);
      policies.value = response.polices;
    } catch (e) {
      errorMessage.value = 'Failed to fetch policies';
    } finally {
      isLoading.value = false;
    }
  }
}
