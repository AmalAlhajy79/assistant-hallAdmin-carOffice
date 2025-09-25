import 'package:get/get.dart';
import '../../data/data_source/user-Message-CarOffice-datasource.dart';
import '../../data/models/fetch-user-MyBooking-model.dart';

class MyRequestsUserBookingController extends GetxController {
  final BookingRemoteDataSource dataSource;

  MyRequestsUserBookingController({required this.dataSource});

  var bookings = <BookingModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var booking_request_Id=0;

  @override
  void onInit() {
    super.onInit();
    fetchBookings();
  }

  Future<void> fetchBookings() async {
    try {
      isLoading.value = true;
      final result = await dataSource.fetchBookings();
      bookings.assignAll(result);
    } catch (e) {
      errorMessage.value = 'Failed to load bookings';
    } finally {
      isLoading.value = false;
    }
  }
}
