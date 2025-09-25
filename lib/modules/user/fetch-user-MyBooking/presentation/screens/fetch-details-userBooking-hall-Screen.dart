import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/data_source/fetch-userBooking-datasource.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/presentation/controller/fetch-user-detailes-myBooking-controller.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/presentation/controller/fetch-userBooking-controller.dart';
import 'package:hall_gradition/modules/user/update-booking-hall-user/presentation/screens/update-booking-hall-user-screen.dart';
import 'dart:math';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/core_components/button.dart';
import '../../../user-payment/presentation/screens/payment-user-screen.dart';
import 'package:intl/intl.dart';

class BookingDetailsPage extends StatelessWidget {
  static const name = '/BookingDetailsPage';
  static final page = GetPage(
    name: name,
    page: () => BookingDetailsPage(),
  );

  final controller = Get.put(BookingController());
  final FetchBookingUserHallController fetchBookingUserHallController =
  Get.put(FetchBookingUserHallController(
      Get.put<BookingDataSource>(BookingDataSource(Dio()))));

  BookingDetailsPage({super.key}) {
    controller.fetchBooking(
        fetchBookingUserHallController.Pub_Id_Booking_request);
  }

  String formatDate(String rawDate) {
    final parsed = DateTime.parse(rawDate);
    return DateFormat("d MMM yyyy").format(parsed); // مثال: 18 Aug 2025
  }

  DateTime parseTime(String rawTime) {
    try {
      return DateFormat("HH:mm").parse(rawTime); // صيغة 24 ساعة
    } catch (_) {
      return DateTime.now();
    }
  }
  Widget _infoRow(IconData icon, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: AppColors.zayteFateh),
          SizedBox(width: 8),
          Expanded(child: Text(value, style: TextStyle(fontSize: 15))),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.zayteFateh));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.zayteFateh,
        title: TextUtiles(
          title: 'Booking Details',
          fontSize: 19.6,
          fontWeight: FontWeight.w500,
        ),
        leading: IconButton(
          icon: Padding(
            padding:  EdgeInsets.only(left: 6.w),
            child: Icon(Icons.arrow_back_ios),
          ),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final booking = controller.booking.value!;

        return SingleChildScrollView(
          padding:
          EdgeInsets.only(left: 7.w, right: 16, top: 16, bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // // === اسم الصالة ===
              // Center(
              //   child: Text(
              //     booking.hall.name,
              //     style: TextStyle(
              //         fontSize: 22.sp,
              //         fontWeight: FontWeight.bold,
              //         color: AppColors.zayteFateh),
              //   ),
              // ),
              SizedBox(height: 2.h),

              // === اسم الصالة ===
              Row(
                children: [
                  Icon(Icons.person, color: Colors.grey[700]),
                  SizedBox(width: 2.w),
                  Text(
                    booking.hall.name,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.zayteFateh),
                  ),
                  // Text(booking.hall.name,
                  //     style:
                  //     TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500)),
                ],
              ),
              SizedBox(height: 1.h),

              // === الموقع ===
              Row(
                children: [
                  Icon(Icons.place, color: Colors.grey[700]),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(booking.hall.location,
                        style: TextStyle(
                            fontSize: 12.sp, fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
              SizedBox(height: 1.h),

              // === السعة ===
              Row(
                children: [
                  Icon(Icons.group, color: Colors.grey[700]),
                  SizedBox(width: 2.w),
                  Text("${booking.hall.capacity} Guests",
                      style:
                      TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500)),
                ],
              ),

              Divider(height: 5.h),

              // === تفاصيل ===
              Text("Details",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.zayteFateh)),

              SizedBox(height: 2.h),

              // === التاريخ ===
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
              // Text("Date",
              //     style:
              //     TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold)),
              SizedBox(height: 1.h),
              Center(
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Icon(Icons.calendar_today,
                            color: AppColors.zayteFateh, size: 30),
                        SizedBox(height: 1.h),
                        Text(
                          formatDate(booking.eventDate),
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 3.h),

              // === الوقت ===
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.2),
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
              // Text("Time",
              //     style:
              //     TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold)),
              SizedBox(height: 1.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text("From",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 11.sp)),
                      SizedBox(height: 1.h),
                      MiniAnalogClock(
                        datetime: parseTime(booking.from),
                        size: 100, // حجم الساعة
                      ),



                    ],
                  ),
                  Column(
                    children: [
                      Text("To",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 11.sp)),
                      SizedBox(height: 1.h),
                      MiniAnalogClock(
                        datetime: parseTime(booking.to),
                        size: 100,
                      ),
                    ],
                  ),
                ],
              ),

              Divider(height: 5.h),

              // === نوع المناسبة ===
              Row(
                children: [
                  Icon(Icons.celebration, color: Colors.grey[700]),
                  SizedBox(width: 2.w),
                  Text(booking.eventType,
                      style:
                      TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500)),
                ],
              ),
              SizedBox(height: 2.h),

              // === عدد الأشخاص ===
              Row(
                children: [
                  Icon(Icons.people_alt, color: Colors.grey[700]),
                  SizedBox(width: 2.w),
                  Text("${booking.guestCount} Guests",
                      style:
                      TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500)),
                ],
              ),

              Divider(height: 5.h),

              // === الخدمات ===
              Text("Services",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.zayteFateh)),
              SizedBox(height: 1.h),
              ...booking.services.map((s) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    margin: EdgeInsets.only(bottom: 1.h),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(s.serviceType,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 12.sp)),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 2.w, bottom: 2.h),
                    child: Text(s.details.join(", "),
                        style: TextStyle(fontSize: 11.sp)),
                  )
                ],
              )),

              Divider(height: 5.h),

              // === الأغاني ===
              Text("Songs ",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.zayteFateh)),
              SizedBox(height: 1.h),
              Table(
                border: TableBorder.all(color: Colors.grey.shade400),
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(2),
                },
                children: [
                  TableRow(
                    decoration:
                    BoxDecoration(color: AppColors.zayteFateh2),
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("Song",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("person name",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                      ),
                    ],
                  ),
                  ...booking.songs.map((s) => TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(s.songName),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(s.personName),
                      ),
                    ],
                  ))
                ],
              ),

              Divider(height: 5.h),

              // === ملاحظات إضافية ===
              if (booking.additionalNotes != null)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade400)),
                  child: Text("Notes: ${booking.additionalNotes!}",
                      style: TextStyle(fontSize: 11.sp)),
                ),

              Divider(height: 5.h),
              _sectionTitle("Payment"),
              Card(
                margin: EdgeInsets.only(top: 8),
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Text("${booking.payment.amount} \$",
                          style: TextStyle(
                              fontSize: 21.2, fontWeight: FontWeight.bold, color: Colors.black)),
                      Spacer(),
                      Text(
                        booking.payment.status,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: booking.payment.status.toLowerCase() == "confirmed"
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 5.h),
              /// ====== Action Buttons ======
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.payment,color: Colors.black54),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.zayteFateh2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: EdgeInsets.symmetric(vertical: 14)),
                      onPressed: () => Get.to(PaymentScreen()),
                      label: Text("Payment to Confirm",style: TextStyle(color: Colors.black87),),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: Icon(Icons.edit, color: AppColors.zayteFateh),
                      style: OutlinedButton.styleFrom(
                          side: BorderSide(color: AppColors.zayteFateh),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: EdgeInsets.symmetric(vertical: 14)),
                      onPressed: () => Get.toNamed(UpdateUserHallBooking.name),
                      label: Text("Update Booking",style: TextStyle(color: Colors.black87)),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: Icon(Icons.cancel, color: Colors.red),
                      style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.red),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: EdgeInsets.symmetric(vertical: 14)),
                      onPressed: () async {
                        await controller.delete_REquestBooking(
                            fetchBookingUserHallController.Pub_Id_Booking_request);
                      },
                      label: Text("Cancel", style: TextStyle(color: Colors.red)),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              // // === الأزرار ===
              // Column(
              //   children: [
              //     ButtonScreen(
              //       title: 'Payment to confirm booking',
              //       onTap: () {
              //         Get.to(PaymentScreen());
              //       },
              //       colorTextStyle: Colors.black87,
              //       fontSize: 14.9,
              //       height: 10.w,
              //       weight: 61.w,
              //       fontWeight: FontWeight.w400,
              //       decoration: BoxDecoration(
              //           color: AppColors.zayteFateh2,
              //           border: Border.all(color: Colors.black54)),
              //     ),
              //     SizedBox(height: 3.h),
              //     Row(
              //       children: [
              //         ButtonScreen(
              //           title: 'Update booking',
              //           onTap: () {
              //             Get.toNamed(UpdateUserHallBooking.name);
              //           },
              //           colorTextStyle: Colors.black87,
              //           fontSize: 14,
              //           height: 9.w,
              //           weight: 38.w,
              //           fontWeight: FontWeight.w400,
              //           decoration: BoxDecoration(
              //               color: AppColors.zayteFateh2,
              //               border: Border.all(color: Colors.black54)),
              //         ),
              //         SizedBox(width: 5.w),
              //         ButtonScreen(
              //           title: 'Cancel',
              //           onTap: () async {
              //             await controller.delete_REquestBooking(
              //               fetchBookingUserHallController
              //                   .Pub_Id_Booking_request,
              //             );
              //           },
              //           colorTextStyle: Colors.black87,
              //           fontSize: 14,
              //           height: 9.w,
              //           weight: 19.w,
              //           fontWeight: FontWeight.w400,
              //           decoration: BoxDecoration(
              //               color: AppColors.zayteFateh2,
              //               border: Border.all(color: Colors.black54)),
              //         ),
              //       ],
              //     ),
              //   ],
              // )
            ],
          ),
        );
      }),
    );
  }
}

// ---------------- MiniAnalogClock ----------------
class MiniAnalogClock extends StatelessWidget {
  final DateTime datetime;
  final double size;
  final Color hourHandColor;
  final Color minuteHandColor;

  const MiniAnalogClock({
    Key? key,
    required this.datetime,
    this.size = 120,
    this.hourHandColor = Colors.black,
    this.minuteHandColor = Colors.black,
  }) : super(key: key);

  String formatTime(DateTime time) {
    // صيغة 12 ساعة بدون أصفار زائدة
    return DateFormat("h:mm a").format(time);
    // لو تفضل 24 ساعة:
    // return DateFormat("H:mm").format(time);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomPaint(
          size: Size(size, size),
          painter: _AnalogClockPainter(
            datetime: datetime,
            hourHandColor: hourHandColor,
            minuteHandColor: minuteHandColor,
          ),
        ),
        SizedBox(height: 8),
        Text(
          formatTime(datetime),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

// ---------------- Painter ----------------
class _AnalogClockPainter extends CustomPainter {
  final DateTime datetime;
  final Color hourHandColor;
  final Color minuteHandColor;

  _AnalogClockPainter({
    required this.datetime,
    required this.hourHandColor,
    required this.minuteHandColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final paintCircle = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final paintBorder = Paint()
      ..color = Colors.black
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    // دائرة الساعة
    canvas.drawCircle(center, radius, paintCircle);
    canvas.drawCircle(center, radius, paintBorder);

    // عقرب الساعات
    final hourAngle =
        (datetime.hour % 12 + datetime.minute / 60) * 30 * pi / 180;
    final hourHand = Offset(
      center.dx + radius * 0.5 * cos(hourAngle - pi / 2),
      center.dy + radius * 0.5 * sin(hourAngle - pi / 2),
    );
    final paintHour = Paint()
      ..color = hourHandColor
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(center, hourHand, paintHour);

    // عقرب الدقائق
    final minuteAngle = datetime.minute * 6 * pi / 180;
    final minuteHand = Offset(
      center.dx + radius * 0.75 * cos(minuteAngle - pi / 2),
      center.dy + radius * 0.75 * sin(minuteAngle - pi / 2),
    );
    final paintMinute = Paint()
      ..color = minuteHandColor
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(center, minuteHand, paintMinute);

    // نقطة الوسط
    final paintCenter = Paint()..color = Colors.black;
    canvas.drawCircle(center, 4, paintCenter);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}





//
// class BookingDetailsPage extends StatelessWidget {
//   static const name = '/BookingDetailsPage';
//   static final page = GetPage(
//     name: name,
//     page: () => BookingDetailsPage(),
//   );
//
//   final controller = Get.put(BookingController());
//   final FetchBookingUserHallController fetchBookingUserHallController =
//   Get.put(FetchBookingUserHallController(
//       Get.put<BookingDataSource>(BookingDataSource(Dio()))));
//
//   BookingDetailsPage({super.key}) {
//     controller.fetchBooking(fetchBookingUserHallController.Pub_Id_Booking_request);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: AppColors.zayteFateh,
//         title: Text("Booking Details",
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios_new),
//           onPressed: () => Get.back(),
//         ),
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         final booking = controller.booking.value!;
//         return SingleChildScrollView(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               /// ====== Hall & Customer Info ======
//               Card(
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 elevation: 4,
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Column(
//                     children: [
//                       Text(
//                         booking.hall.name,
//                         style: TextStyle(
//                             fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.zayteFateh),
//                       ),
//                       SizedBox(height: 16),
//                       _infoRow(Icons.person, booking.hall.name ?? "Unknown"),
//                       _infoRow(Icons.location_on, booking.hall.location),
//                       _infoRow(Icons.groups, "${booking.hall.capacity} guests"),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 20),
//
//               /// ====== Calendar (Date) ======
//               _sectionTitle("Date"),
//               SizedBox(height: 8),
//               Card(
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: TableCalendar(
//                     focusedDay: DateTime.parse(booking.eventDate),
//                     firstDay: DateTime.now().subtract(Duration(days: 365)),
//                     lastDay: DateTime.now().add(Duration(days: 365)),
//                     headerStyle: HeaderStyle(
//                         formatButtonVisible: false, titleCentered: true),
//                     calendarStyle: CalendarStyle(
//                       todayDecoration: BoxDecoration(
//                         color: AppColors.zayteFateh,
//                         shape: BoxShape.circle,
//                       ),
//                       selectedDecoration: BoxDecoration(
//                         color: Colors.orange,
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                     selectedDayPredicate: (day) {
//                       return isSameDay(day, DateTime.parse(booking.eventDate));
//                     },
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 20),
//
//               /// ====== Time (Circular Clock) ======
//               _sectionTitle("Time"),
//               SizedBox(height: 8),
//               Card(
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//                   child: Column(
//                     children: [
//                       Text("From ${booking.from} To ${booking.to}",
//                           style: TextStyle(
//                               fontSize: 16, fontWeight: FontWeight.bold)),
//                       SizedBox(height: 16),
//                       SizedBox(
//                         height: 180,
//                         child: Stack(
//                           alignment: Alignment.center,
//                           children: [
//                             CircularProgressIndicator(
//                               value: 1,
//                               strokeWidth: 12,
//                               backgroundColor: Colors.grey.shade300,
//                               valueColor:
//                               AlwaysStoppedAnimation(AppColors.zayteFateh),
//                             ),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(Icons.access_time, size: 40, color: AppColors.zayteFateh),
//                                 Text("${booking.from} - ${booking.to}",
//                                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//                               ],
//                             )
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 20),
//
//               /// ====== Event Info ======
//               _sectionTitle("Event"),
//               Card(
//                 margin: EdgeInsets.only(top: 8),
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Column(
//                     children: [
//                       _infoRow(Icons.celebration, booking.eventType),
//                       _infoRow(Icons.people, "${booking.guestCount} guests"),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 20),
//
//               /// ====== Services ======
//               _sectionTitle("Services"),
//               SizedBox(height: 8),
//               Column(
//                 children: booking.services.map((s) {
//                   return Card(
//                     elevation: 2,
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                     child: Padding(
//                       padding: EdgeInsets.all(12),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(s.serviceType,
//                               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                           SizedBox(height: 6),
//                           Text(s.details.join(", "),
//                               style: TextStyle(color: Colors.black87, fontSize: 14)),
//                         ],
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//
//               SizedBox(height: 20),
//
//               /// ====== Songs in Table ======
//               if (booking.songs.isNotEmpty) ...[
//                 _sectionTitle("Requested Songs"),
//                 SizedBox(height: 8),
//                 Card(
//                   elevation: 3,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                   child: DataTable(
//                     headingRowColor: MaterialStateProperty.all(AppColors.zayteFateh2),
//                     columns: [
//                       DataColumn(
//                           label: Text("Song",
//                               style: TextStyle(fontWeight: FontWeight.bold))),
//                       DataColumn(
//                           label: Text("person name",
//                               style: TextStyle(fontWeight: FontWeight.bold))),
//                     ],
//                     rows: booking.songs
//                         .map((s) => DataRow(cells: [
//                       DataCell(Text(s.songName)),
//                       DataCell(Text(s.personName)),
//                     ]))
//                         .toList(),
//                   ),
//                 ),
//               ],
//
//               SizedBox(height: 20),
//
//               /// ====== Notes ======
//               if (booking.additionalNotes != null) ...[
//                 _sectionTitle("Notes"),
//                 Card(
//                   margin: EdgeInsets.only(top: 8),
//                   color: Colors.yellow.shade50,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                   child: Padding(
//                     padding: EdgeInsets.all(12),
//                     child: Text(
//                       booking.additionalNotes!,
//                       style: TextStyle(fontSize: 15, color: Colors.black87),
//                     ),
//                   ),
//                 ),
//               ],
//
//               SizedBox(height: 20),
//
//               /// ====== Payment ======
//               _sectionTitle("Payment"),
//               Card(
//                 margin: EdgeInsets.only(top: 8),
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Row(
//                     children: [
//                       Text("${booking.payment.amount} \$",
//                           style: TextStyle(
//                               fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)),
//                       Spacer(),
//                       Text(
//                         booking.payment.status,
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           color: booking.payment.status.toLowerCase() == "confirmed"
//                               ? Colors.green
//                               : Colors.red,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 24),
//
//               /// ====== Action Buttons ======
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       icon: Icon(Icons.payment),
//                       style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.zayteFateh2,
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                           padding: EdgeInsets.symmetric(vertical: 14)),
//                       onPressed: () => Get.to(PaymentScreen()),
//                       label: Text("Confirm Payment"),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton.icon(
//                       icon: Icon(Icons.edit, color: AppColors.zayteFateh),
//                       style: OutlinedButton.styleFrom(
//                           side: BorderSide(color: AppColors.zayteFateh),
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                           padding: EdgeInsets.symmetric(vertical: 14)),
//                       onPressed: () => Get.toNamed(UpdateUserHallBooking.name),
//                       label: Text("Update Booking"),
//                     ),
//                   ),
//                   SizedBox(width: 12),
//                   Expanded(
//                     child: OutlinedButton.icon(
//                       icon: Icon(Icons.cancel, color: Colors.red),
//                       style: OutlinedButton.styleFrom(
//                           side: BorderSide(color: Colors.red),
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                           padding: EdgeInsets.symmetric(vertical: 14)),
//                       onPressed: () async {
//                         await controller.delete_REquestBooking(
//                             fetchBookingUserHallController.Pub_Id_Booking_request);
//                       },
//                       label: Text("Cancel", style: TextStyle(color: Colors.red)),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 30),
//             ],
//           ),
//         );
//       }),
//     );
//   }
//
//   Widget _infoRow(IconData icon, String value) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         children: [
//           Icon(icon, color: AppColors.zayteFateh),
//           SizedBox(width: 8),
//           Expanded(child: Text(value, style: TextStyle(fontSize: 15))),
//         ],
//       ),
//     );
//   }
//
//   Widget _sectionTitle(String title) {
//     return Text(title,
//         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.zayteFateh));
//   }
// }




// class BookingDetailsPage extends StatelessWidget {
//   static const name = '/BookingDetailsPage';
//   static final page = GetPage(
//     name: name,
//     page: () => BookingDetailsPage(),
//   );
//
//   final controller = Get.put(BookingController());
//   final FetchBookingUserHallController fetchBookingUserHallController =
//   Get.put(FetchBookingUserHallController(
//       Get.put<BookingDataSource>(BookingDataSource(Dio()))));
//
//   BookingDetailsPage({super.key}) {
//     controller.fetchBooking(fetchBookingUserHallController.Pub_Id_Booking_request);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         elevation: 4,
//         backgroundColor: AppColors.zayteFateh,
//         title: Text(
//           'Booking Details',
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios_new),
//           onPressed: () => Get.back(),
//         ),
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         final booking = controller.booking.value!;
//         return SingleChildScrollView(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             children: [
//               /// =================== HALL INFO ===================
//               Card(
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 elevation: 3,
//                 margin: EdgeInsets.only(bottom: 16),
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Center(
//                         child: Text(
//                           booking.hall.name,
//                           style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                               color: AppColors.zayteFateh),
//                         ),
//                       ),
//                       SizedBox(height: 16),
//                       _infoRow(Icons.person, "Customer", booking.hall.name ?? "Unknown"),
//                       _infoRow(Icons.location_on, "Location", booking.hall.location),
//                       _infoRow(Icons.groups, "Capacity", "${booking.hall.capacity} guests"),
//                     ],
//                   ),
//                 ),
//               ),
//
//               /// =================== EVENT DETAILS ===================
//               _sectionTitle("Event Details"),
//               SizedBox(height: 8),
//               Card(
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 elevation: 3,
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Column(
//                     children: [
//                       _infoRow(Icons.celebration, "Type", booking.eventType),
//                       _infoRow(Icons.calendar_today, "Date", booking.eventDate),
//                       _infoRow(Icons.access_time, "Time", "From ${booking.from} → To ${booking.to}"),
//                       _infoRow(Icons.people, "Guests", booking.guestCount.toString()),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 16),
//
//               /// =================== SERVICES ===================
//               _sectionTitle("Services"),
//               SizedBox(height: 8),
//               Column(
//                 children: booking.services.map((s) {
//                   return Container(
//                     margin: EdgeInsets.only(bottom: 12),
//                     padding: EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.grey.shade300),
//                       boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(s.serviceType,
//                             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                         SizedBox(height: 6),
//                         Text(s.details.join(", "),
//                             style: TextStyle(color: Colors.black87, fontSize: 14)),
//                       ],
//                     ),
//                   );
//                 }).toList(),
//               ),
//
//               SizedBox(height: 16),
//
//               /// =================== SONGS ===================
//               if (booking.songs.isNotEmpty) ...[
//                 _sectionTitle("Requested Songs"),
//                 SizedBox(height: 8),
//                 Column(
//                   children: booking.songs.map((s) {
//                     return Card(
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                       elevation: 2,
//                       child: ListTile(
//                         leading: Icon(Icons.music_note, color: AppColors.zayteFateh),
//                         title: Text(s.songName),
//                         subtitle: Text("Requested by: ${s.personName}"),
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ],
//
//               SizedBox(height: 16),
//
//               /// =================== NOTES ===================
//               if (booking.additionalNotes != null) ...[
//                 _sectionTitle("Notes"),
//                 SizedBox(height: 8),
//                 Card(
//                   color: Colors.yellow.shade50,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                   child: Padding(
//                     padding: EdgeInsets.all(12),
//                     child: Text(
//                       booking.additionalNotes!,
//                       style: TextStyle(fontSize: 15, color: Colors.black87),
//                     ),
//                   ),
//                 ),
//               ],
//
//               SizedBox(height: 16),
//
//               /// =================== PAYMENT ===================
//               _sectionTitle("Payment"),
//               SizedBox(height: 8),
//               Card(
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 elevation: 3,
//                 child: Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Row(
//                     children: [
//                       Text(
//                         "${booking.payment.amount} \$",
//                         style: TextStyle(
//                             fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
//                       ),
//                       Spacer(),
//                       Text(
//                         booking.payment.status,
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           color: booking.payment.status.toLowerCase() == "confirmed"
//                               ? Colors.green
//                               : Colors.red,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 20),
//
//               /// =================== ACTION BUTTONS ===================
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       icon: Icon(Icons.payment),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.zayteFateh2,
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                         padding: EdgeInsets.symmetric(vertical: 14),
//                       ),
//                       onPressed: () => Get.to(PaymentScreen()),
//                       label: Text("Confirm Payment"),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     child: OutlinedButton.icon(
//                       icon: Icon(Icons.edit, color: AppColors.zayteFateh),
//                       style: OutlinedButton.styleFrom(
//                         side: BorderSide(color: AppColors.zayteFateh),
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                         padding: EdgeInsets.symmetric(vertical: 14),
//                       ),
//                       onPressed: () => Get.toNamed(UpdateUserHallBooking.name),
//                       label: Text("Update Booking"),
//                     ),
//                   ),
//                   SizedBox(width: 12),
//                   Expanded(
//                     child: OutlinedButton.icon(
//                       icon: Icon(Icons.cancel, color: Colors.red),
//                       style: OutlinedButton.styleFrom(
//                         side: BorderSide(color: Colors.red),
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                         padding: EdgeInsets.symmetric(vertical: 14),
//                       ),
//                       onPressed: () async {
//                         await controller.delete_REquestBooking(
//                             fetchBookingUserHallController.Pub_Id_Booking_request);
//                       },
//                       label: Text("Cancel", style: TextStyle(color: Colors.red)),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 30),
//             ],
//           ),
//         );
//       }),
//     );
//   }
//
//   /// ==== Widgets for Clean Code ====
//   Widget _infoRow(IconData icon, String label, String value) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         children: [
//           Icon(icon, color: AppColors.zayteFateh),
//           SizedBox(width: 8),
//           Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold)),
//           Expanded(child: Text(value, style: TextStyle(fontSize: 15))),
//         ],
//       ),
//     );
//   }
//
//   Widget _sectionTitle(String title) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Text(
//         title,
//         style: TextStyle(
//             fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.zayteFateh),
//       ),
//     );
//   }
// }



// class BookingDetailsPage extends StatelessWidget {
//   static const name = '/BookingDetailsPage';
//   static final page = GetPage(
//       name: name, page: () => BookingDetailsPage(),
//      // binding: FetchBookingUserHallBinding()
//   );
//   final controller = Get.put(BookingController());
//
//   final FetchBookingUserHallController fetchBookingUserHallController = Get.put(FetchBookingUserHallController(Get.put<BookingDataSource>(BookingDataSource(Dio()))));
//   BookingDetailsPage({super.key}) {
//     controller.fetchBooking(fetchBookingUserHallController.Pub_Id_Booking_request);
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.zayteFateh,
//         title:  TextUtiles(title:'Booking Details',fontSize: 19.6,fontWeight: FontWeight.w400,),
//         leading: IconButton(icon:Icon(Icons.arrow_back_sharp) , onPressed: () {Get.back(); },),
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         final booking = controller.booking.value!;
//         return SingleChildScrollView(
//           padding:  EdgeInsets.only(left: 7.w,right: 16,top: 16,bottom: 20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _sectionTitle("Hall:",),
//               _infoTile("Name", booking.hall.name),
//               _infoTile("Location", booking.hall.location),
//               _infoTile("Capacity", "${booking.hall.capacity} guests"),
//
//               const Divider(height: 32),
//
//               _sectionTitle("Event Details:"),
//               _infoTile("Type", booking.eventType),
//               _infoTile("Date", booking.eventDate),
//               _infoTile("From", booking.from),
//               _infoTile("To", booking.to),
//               _infoTile("Guest Count", booking.guestCount.toString()),
//
//               const Divider(height: 32),
//
//               _sectionTitle("Services:"),
//               ...booking.services.map((s) => _infoTile(s.serviceType, s.details.join(", "))),
//
//               const Divider(height: 32),
//
//               _sectionTitle("Requested Songs:"),
//               ...booking.songs.map((s) => _infoTile(s.personName, s.songName)),
//
//               const Divider(height: 32),
//
//               _sectionTitle("Payment:"),
//               _infoTile("Amount", "${booking.payment.amount} \$"),
//               _infoTile("Status", booking.payment.status),
//
//               const Divider(height: 32),
//
//               if (booking.additionalNotes != null)
//                 _infoTile("Additional Notes", booking.additionalNotes!),
//
//               Padding(
//                 padding: EdgeInsets.only( top: 5.w),
//                 child: Column(
//                   children: [
//                     Row(
//                       children: [
//                         ButtonScreen(
//                           title: 'Payment to confirm booking',
//                           onTap: () {
//                             Get.to(PaymentScreen());
//                           },
//                           colorTextStyle: Colors.black87,
//                           fontSize: 14.9,
//                           height: 10.w,
//                           weight: 61.w,
//                           fontWeight: FontWeight.w400,
//                           decoration: BoxDecoration(
//                               color: AppColors.zayteFateh2,
//                               border: Border(
//                                   bottom: BorderSide(color: Colors.black54),
//                                   right: BorderSide(color: Colors.black54),
//                                   left: BorderSide(color: Colors.black54),
//                                   top: BorderSide(color: Colors.black54))),
//                         ),
//                       ],
//                     ),
//
//                     SizedBox(height: 5.w,),
//                     Row(
//                       children: [
//                         ButtonScreen(
//                           title: 'Update booking',
//                           onTap: () {
//                             Get.toNamed(UpdateUserHallBooking.name);
//                           },
//                           colorTextStyle: Colors.black87,
//                           fontSize: 14,
//                           height: 9.w,
//                           weight: 38.w,
//                          fontWeight: FontWeight.w400,
//                           decoration: BoxDecoration(
//                               color: AppColors.zayteFateh2,
//                               border: Border(
//                                   bottom: BorderSide(color: Colors.black54),
//                                   right: BorderSide(color: Colors.black54),
//                                   left: BorderSide(color: Colors.black54),
//                                   top: BorderSide(color: Colors.black54))),
//                         ),
//                         SizedBox(width: 5.w,),
//                         ButtonScreen(
//                           title: 'Cancel',
//                           onTap: () async {
//                             print('Pub_Id_Booking_request ...delete_REquestBooking');
//                             print(fetchBookingUserHallController.Pub_Id_Booking_request);
//
//                             await controller.delete_REquestBooking(
//                               fetchBookingUserHallController.Pub_Id_Booking_request,
//                             );
//                           },
//                           colorTextStyle: Colors.black87,
//                           fontSize: 14,
//                           height: 9.w,
//                           weight: 19.w,
//                           fontWeight: FontWeight.w400,
//                           decoration: BoxDecoration(
//                             color: AppColors.zayteFateh2,
//                             border: Border(
//                               bottom: BorderSide(color: Colors.black54),
//                               right: BorderSide(color: Colors.black54),
//                               left: BorderSide(color: Colors.black54),
//                               top: BorderSide(color: Colors.black54),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 6.w,)
//                   ],
//                 ),
//               ),
//
//             ],
//           ),
//         );
//       }),
//     );
//   }
//
//   Widget _infoTile(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         children: [
//           Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
//           Expanded(child: Text(value)),
//         ],
//       ),
//     );
//   }
//
//   Widget _sectionTitle(String title) {
//     return Padding(
//       padding:  EdgeInsets.symmetric(vertical: 8),
//       child: Text(
//         title,
//         style:  TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.zayteFateh),
//       ),
//     );
//   }
// }

