import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/view-Mydatails-request-carOffice-forUser/presentation/controller/view-Mydatails-request-carOffice-binding.dart';
import 'package:hall_gradition/modules/user/view-Mydatails-request-carOffice-forUser/presentation/controller/view-Mydatails-request-carOffice-controller.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../My-requests-CarOffice/presentation/controller/user-Message-CarOffice-controller.dart';
import '../../data/view-Mydatails-request-carOffice-model.dart';

class ViewMydatailsRequestCarOfficeScreen extends StatelessWidget {
  static const name = '/ViewMydatailsRequestCarOfficeScreen';
  static final page =
      GetPage(name: name, page: () => ViewMydatailsRequestCarOfficeScreen());

  ViewMydatailsRequestCarOfficeScreen({super.key});

  final ViewRequestCarOfficeController controller =
      Get.put(ViewRequestCarOfficeController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.zayteFateh,
        title: Obx(() {
          if (controller.isLoading.value) {
            return const Text("Loading...");
          }
          final office = controller.officeDetails.value;
          return Text(
            office?.officeName ?? 'Office Name',
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 20,
              fontWeight: FontWeight.w400,
            ),
          );
        }),
        leading: Padding(
          padding: EdgeInsets.only(left: 5.5.w),
          child: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          ),
        ),
        actions: [
          Obx(() {
            final office = controller.officeDetails.value;
            if (office == null) return const SizedBox();
            return IconButton(
              onPressed: () {
                Get.to(() => ResponsesScreen(responses: office.responses));
              },
              icon: Padding(
                padding: EdgeInsets.only(right: 5.w),
                child: const Icon(Icons.chat_bubble_outline, color: Colors.black87),
              ),
            );
          }),
        ],
      ),
      backgroundColor: const Color(0xFFF5F6FA),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final office = controller.officeDetails.value!;
        final booking = office.bookingDetails;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

               SizedBox(height: 6.w),

              Padding(
                padding: EdgeInsets.only(left: 7.w),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.2), // رمادي فاتح شفاف
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Date",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _dateCard(booking.dateDay),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              Padding(
                padding: EdgeInsets.only(left: 7.w),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.2), // رمادي فاتح شفاف
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Time",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Clock for From-To Time
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          const Text("From",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12.5)),
                          const SizedBox(height: 4),
                          SizedBox(
                            height: 100,
                            width: 100,
                            child: CustomPaint(
                              painter: ClockPainter(time: booking.time),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(booking.time,
                              style: const TextStyle(
                                  fontSize: 14, color: Colors.black87)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          const Text("To",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 13)),
                          const SizedBox(height: 4),
                          SizedBox(
                            height: 100,
                            width: 100,
                            child: CustomPaint(
                              painter: ClockPainter(
                                  time: booking.time), // هنا الوقت النهائي
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(booking.time, // الوقت النهائي
                              style: const TextStyle(
                                  fontSize: 14, color: Colors.black87)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Booking Details Card
              Padding(
                padding: EdgeInsets.only(left: 5.w,top: 4.w,bottom: 4.w),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.2), // رمادي فاتح شفاف
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Booking Details",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding:  EdgeInsets.only(left: 5.w,right: 5.w),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _detailRow("From", booking.from, Icons.location_on),
                        _detailRow("To", booking.to, Icons.location_on),
                        _detailRow(
                            "Car Type", booking.carType, Icons.directions_car),
                        _detailRow("Number of Cars", booking.numCar.toString(),
                            Icons.confirmation_num),
                        // _detailRow(
                        //     "Description", booking.description, Icons.note),
                      ],
                    ),
                  ),
                ),
              ),

              // === ملاحظات إضافية ===Description
              Padding(
                padding: EdgeInsets.only(left: 6.w,top: 6.w,bottom: 5.w),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.2), // رمادي فاتح شفاف
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Description",
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (booking.description != null)
                Padding(
                  padding:  EdgeInsets.only(left: 6.w,right: 4.w,bottom: 2.w),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade400)),
                    child: Text("Notes :  ${booking.description!}",
                        style: TextStyle(fontSize: 11.sp)),
                  ),
                ),
              const SizedBox(height: 32),
            ],
          ),
        );
      }),
    );
  }

  Widget _detailRow(String title, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        //color: Colors.black,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 8),
          Text(
            "$title:  ",
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(color: AppColors.zayteGamiq, fontSize: 17),
            ),
          ),
        ],
      ),
    );
  }
}

// شاشة الردود المنفصلة
class ResponsesScreen extends StatelessWidget {
  final List<ResponseItem> responses;

   ResponsesScreen({super.key, required this.responses});
  final ViewRequestCarOfficeController controller =
  Get.put(ViewRequestCarOfficeController());
  final MyRequestsUserBookingController myRequestsUserBookingController = Get.find<MyRequestsUserBookingController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Responses",
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.w400, color: Colors.black87),
        ),
        backgroundColor: AppColors.zayteFateh,
        leading: Padding(
          padding: EdgeInsets.only(left: 5.5.w),
          child: IconButton(
            onPressed: () => Get.back(),
            icon:  Icon(Icons.arrow_back_ios, color: Colors.black87),
          ),
        ),
      ),
      body: responses.isEmpty
          ? RefreshIndicator(
          onRefresh: () async {
            await controller.fetchBookingDetails(myRequestsUserBookingController.booking_request_Id);
          },child: const Center(child: Text("No responses yet.")))
          : Padding(
            padding:  EdgeInsets.only(top:4.w ),
            child:RefreshIndicator(
              onRefresh: () async {
                await controller.fetchBookingDetails(myRequestsUserBookingController.booking_request_Id);              },
              child: ListView.builder(
                  itemCount: responses.length,
                  itemBuilder: (context, index) {
                    final res = responses[index];
                    return Container(
                      height: 28.w,
                      child: Card(
                        color: Colors.white,
                        margin:  EdgeInsets.only(left: 5.w,right: 5.w,top: 3.w),
                        child: ListTile(
                          leading: const Icon(Icons.chat_bubble_outline),
                          title: TextUtiles(
                              title: res.responseContent,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              colorTextStyle: Colors.black),
                          subtitle: TextUtiles(
                              title: Get.find<ViewRequestCarOfficeController>()
                                  .formatTelegramStyleDate(res.responseDate),
                              fontSize: 11,
                              colorTextStyle: Colors.grey),
                        ),
                      ),
                    );
                  },
                ),
            ),
          ),
    );
  }
}

// Painter للساعة الدائرية
class ClockPainter extends CustomPainter {
  final String time; // "HH:mm"
  ClockPainter({required this.time});

  @override
  void paint(Canvas canvas, Size size) {
    final paintCircle = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    canvas.drawCircle(center, radius, paintCircle);

    final paintHour = Paint()
      ..color = Colors.blue
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final parts = time.split(":");
    final hour = int.tryParse(parts[0]) ?? 0;
    final minute = int.tryParse(parts[1]) ?? 0;

    final hourAngle = ((hour % 12 + minute / 60) * 30) * 3.1415926535 / 180;
    final handLength = radius * 0.6;

    final handX = center.dx + handLength * sin(hourAngle);
    final handY = center.dy - handLength * cos(hourAngle);

    canvas.drawLine(center, Offset(handX, handY), paintHour);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

Widget _dateCard(String dateString) {
  final date = DateTime.tryParse(dateString);
  if (date == null) return const Text("Invalid Date");

  final day = DateFormat('d').format(date); // اليوم بدون أصفار
  final month = DateFormat('MMM').format(date); // اختصار الشهر
  final year = DateFormat('yyyy').format(date); // السنة

  return Container(
    width: 80,
    height: 60,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.3),
          blurRadius: 6,
          spreadRadius: 2,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 3),
        Text(
          "$month $year",
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black54,
          ),
        ),
        SizedBox(height: 1),
        Text(
          day,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    ),
  );
}

// class ViewMydatailsRequestCarOfficeScreen extends StatelessWidget {
//   static const name = '/ViewMydatailsRequestCarOfficeScreen';
//   static final page = GetPage(
//       name: name, page: () => ViewMydatailsRequestCarOfficeScreen(),
//       //binding: ViewMyRequestsUserBinding()
//       );
//   ViewMydatailsRequestCarOfficeScreen({super.key});
//   final ViewRequestCarOfficeController controller = Get.put(ViewRequestCarOfficeController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F6FA),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         final office = controller.officeDetails.value!;
//         final booking = office.bookingDetails;
//
//         return SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header
//               Container(
//                 height: 22.w,
//                 width: double.infinity,
//                 color: AppColors.zayteFateh,
//                 padding: EdgeInsets.only(top: 2.w),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     SizedBox(width: 4.w),
//                     IconButton(
//                       onPressed: () => Get.back(),
//                       icon: const Icon(Icons.arrow_back_ios, size: 20),
//                     ),
//                     SizedBox(width: 21.w),
//                     Expanded(
//                       child: Text(
//                         office.officeName,
//                         style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const SizedBox(height: 20),
//               Padding(
//                 padding:  EdgeInsets.only(left: 5.w,right: 5.w),
//                 child: Column(
//                   children: [
//                     // Responses
//                     Row(
//                       children: [
//                         Text(
//                           "All responses",
//                           style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 12),
//                     if (office.responses.isEmpty)
//                       const Text("No responses yet."),
//                     ...office.responses.map((res) => Card(
//                       elevation: 2,
//                       margin: const EdgeInsets.symmetric(vertical: 6),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                       child: ListTile(
//                           leading: const Icon(Icons.chat_bubble_outline),
//                           title: TextUtiles(title:res.responseContent,fontSize: 15.1,fontWeight: FontWeight.w500,colorTextStyle: Colors.black,),
//                           subtitle: TextUtiles(
//                             title:controller.formatTelegramStyleDate(res.responseDate),
//                             fontSize: 11,
//                             colorTextStyle: Colors.grey,
//                           )
//                       ),
//                     )),
//
//                     const SizedBox(height: 24),
//                     // Booking Details Card
//                      Row(
//                        children: [
//                          Text(
//                           "Booking Details",
//                           style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//                                              ),
//                        ],
//                      ),
//                     const SizedBox(height: 20),
//                     Card(
//                       elevation: 4,
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//
//                             const SizedBox(height: 12),
//                             _detailRow("From ", booking.from),
//                             _detailRow("To ", booking.to),
//                             _detailRow("Date ", booking.dateDay),
//                             _detailRow("Time ", booking.time),
//                             _detailRow("Car Type ", booking.carType),
//                             _detailRow("Number of Cars ", booking.numCar.toString()),
//                             _detailRow("Description ", booking.description),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//
//
//             ],
//           ),
//         );
//       }),
//     );
//   }
//
//   Widget _detailRow(String title, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         children: [
//           Text(
//             "$title :  ",
//             style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.grey),
//           ),
//           Expanded(
//             child: TextUtiles(
//               title: value,
//              fontSize: 14, colorTextStyle: Colors.black87
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
