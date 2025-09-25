import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../data/data_source/view-Offer-data_source.dart';
import '../../data/models/view-Offer-model.dart';

class OffersController extends GetxController {
  final OffersRemoteDataSource dataSource;

  OffersController({required this.dataSource});

  var offers = <OfferModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOffers();
  }

 Future<void> fetchOffers() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await dataSource.getActiveOffers();
      offers.assignAll(result);
    } catch (e) {
      errorMessage.value = 'حدث خطأ أثناء جلب العروض: $e';
    } finally {
      isLoading.value = false;
    }
  }
}

