import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../data/data_source/nearby-hall-user-dataSource.dart';
import '../../data/models/nearby-hall-user-model.dart';

class HallsController extends GetxController {
  final HallsRemoteNearbyDataSource dataSource;

  HallsController({required this.dataSource});

  var halls = <HallNearby>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHalls();
  }

  Future<void> fetchHalls() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final list = await dataSource.fetchNearbyHalls();
      halls.assignAll(list);
    } catch (e) {
      errorMessage.value = 'error when upload data.$e';
      print('error when upload data.$e');
    } finally {
      isLoading.value = false;
    }
  }
}
