import 'package:get/get.dart';

import '../../../data/models/vieProfile-client-model.dart';
import '../../../data/vieProfile-hall-admin-data-source.dart';

class ViewProfileUserController extends GetxController {

  var userProfile = Rxn<UserProfile>();
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  ViewProfileHallAdminDataSource _dataSource= ViewProfileHallAdminDataSource();
  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
  }

  Future<void> loadUserProfile() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final profile = await _dataSource.fetchUserProfile();
      userProfile.value = profile;

      print('✅ Loaded profile: ${profile.name}, ${profile.email}');
    } catch (e) {
      errorMessage.value = '❌ Failed to load profile: $e';
      print(errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }
}

