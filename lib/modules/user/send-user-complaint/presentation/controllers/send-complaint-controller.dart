import 'package:get/get.dart';

import '../../data/data_source/send-complaint-data_source.dart';

class ComplaintController extends GetxController {
  final ComplaintDataSource dataSource;

  ComplaintController(this.dataSource);

  var isLoading = false.obs;
  var complaintText = ''.obs;
  var message = ''.obs;

  Future<void> sendComplaint(int id) async {
    if (complaintText.value.trim().isEmpty) {
      message.value = 'write your complaint';
      return;
    }

    try {
      isLoading.value = true;
      final result = await dataSource.sendComplaint(id, complaintText.value);
      message.value = result;
    } catch (e) {
      message.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
