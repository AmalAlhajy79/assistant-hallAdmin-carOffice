
import 'package:get/get.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/data_source/fetch-userBooking-datasource.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/models/fetch-user-MyBooking-model.dart';

class FetchBookingUserHallController extends GetxController {
  final BookingDataSource dataSource;

  FetchBookingUserHallController(this.dataSource);

  var bookings = <Booking>[].obs;
  var isLoading = true.obs;
 var Pub_Id_Booking_request = 0;
  var hall_booking_Price = '0';

  @override
  void onInit() {
    fetchBookings();
    super.onInit();
  }

  Future<void> fetchBookings() async {
    try {
      isLoading(true);
      bookings.value = await dataSource.getBookings();
    } catch (e) {
      print("Error fetching bookings: $e");
    } finally {
      isLoading(false);
    }
  }
}
