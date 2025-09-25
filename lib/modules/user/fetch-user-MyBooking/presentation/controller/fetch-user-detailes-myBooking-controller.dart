import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/data_source/fech-user-details-myBooking-datasource.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/data_source/fetch-userBooking-datasource.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/models/fetch-user-details-myBooking-model.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/presentation/controller/fetch-userBooking-controller.dart';


class BookingController extends GetxController {
  var isLoading = true.obs;
  var booking = Rxn<Booking>();

  final BookingApi _bookingApi = BookingApi();
  final FetchBookingUserHallController fetchBookingUserHallController = Get.put(FetchBookingUserHallController(Get.put<BookingDataSource>(BookingDataSource(Dio()))));

  void fetchBooking(int id) async {
    try {
      isLoading(true);
      final result = await _bookingApi.getBookingDetails(id);
      booking(result);
    } catch (e) {
      print("Error fetching booking: $e");
    } finally {
      isLoading(false);
    }
  }
  Future<void> delete_REquestBooking(int id) async {
    try {
      isLoading(true);
      final response = await _bookingApi.delete_booking(id);

      // تأكد من أن response نفسه Map
      if (response is Map<String, dynamic>) {
        final original = response['original'];

        if (original is String) {
          // الحالة 1: لا يمكن الحذف
          Get.defaultDialog(
            title: 'تنبيه',
            middleText: original,
            textConfirm: 'رجوع',
            onConfirm: () => Get.back(),
          );
        } else if (original is Map<String, dynamic>) {
          final message = original['message'];
          final confirmPenalty = original['confirm_penalty_required'];

          if (message == 'تم حذف الحجز بنجاح.') {
            // الحالة 2: تم الحذف
            Get.defaultDialog(
              title: 'نجاح',
              middleText: message,
              textConfirm: 'موافق',
              onConfirm: () {
                Get.back(); // يغلق الديالوغ
                Get.back(); // يرجع للخلف
                fetchBookingUserHallController.fetchBookings();
              },
            );
          } else if (confirmPenalty == true) {
            // الحالة 3: غرامة مطلوبة
            Get.defaultDialog(
              title: 'تنبيه',
              middleText: message ?? "يُرجى التأكيد.",
              textConfirm: 'متابعة',
              textCancel: 'إلغاء',
              onCancel: () => Get.back(),
              onConfirm: () async {
                Get.back();
                await confirmPenaltyDelete(id);
              },
            );
          }
        }
      } else {
        print("response ليس Map كما هو متوقع.");
      }
    } catch (e) {
      print("خطأ أثناء حذف الحجز: $e");
    } finally {
      isLoading(false);
    }
  }





  Future<void> confirmPenaltyDelete(int id) async {
    try {
      isLoading(true);
      final result = await _bookingApi.confirm_delete_booking(id);
      final original = result['original'];

      String message = original['message'] ?? 'تمت العملية.';

      Get.defaultDialog(
        title: 'نتيجة العملية',
        middleText: message,
        textConfirm: 'موافق',
        onConfirm: () {
          Get.back(); // يغلق الديالوغ
          Get.back(); // يرجع للخلف
          fetchBookingUserHallController.fetchBookings();
        },
      );
    } catch (e) {
      print("خطأ أثناء تأكيد دفع الغرامة: $e");
    } finally {
      isLoading(false);
    }
  }


  // void delete_REquestBooking(int id) async {
  //   try {
  //     isLoading(true);
  //     await _bookingApi.delete_booking(id);
  //     fetchBookingUserHallController.fetchBookings();
  //    // fetchBooking(1);
  //   } finally {
  //     isLoading(false);
  //   }
  // }

  var isConfirmed = false.obs;

  // Future<void> confirmBooking(int bookingId) async {
  //   isLoading.value = true;
  //   final result = await _bookingApi.confirmBooking(bookingId);
  //   isConfirmed.value = result;
  //   isLoading.value = false;
  //
  //   if (result) {
  //     Get.snackbar('نجاح', 'تم تأكيد الحجز بنجاح');
  //   } else {
  //     Get.snackbar('فشل', 'حدث خطأ أثناء تأكيد الحجز');
  //   }
  // }

}
