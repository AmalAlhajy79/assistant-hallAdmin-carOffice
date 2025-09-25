import 'package:get/get.dart';

import '../../data/data_source/search-user-dataSource.dart';
import '../../data/models/search-user-model.dart';


class HallSearchController extends GetxController {
  final HallDataSource dataSource;

  HallSearchController(this.dataSource);

  var halls = <Hall>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  Future<void> searchHalls({String? name, String? location, int? capacity}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      halls.clear();

      final results = await dataSource.searchHalls(
        name: name,
        location: location,
        capacity: capacity,
      );

      if (results.isEmpty) {
        errorMessage.value = "No results found";
      } else {
        halls.assignAll(results);
      }
    } catch (e) {
      errorMessage.value = "Something went wrong, please try again";
    } finally {
      isLoading.value = false;
    }
  }
}
