import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/data/data_source/fetch-userBooking-datasource.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/components/bottomNavigation.dart';
import '../controller/fetch-user-booking-binding.dart';
import '../controller/fetch-userBooking-controller.dart';
import 'fetch-details-userBooking-hall-Screen.dart';



class UserBookingHallListPage extends StatelessWidget {

    static const name = '/UserBookingHallListPage';
  static final page = GetPage(
      name: name, page: () => UserBookingHallListPage(),
      binding: FetchBookingUserHallBinding());

  final FetchBookingUserHallController controller = Get.put(FetchBookingUserHallController(Get.put<BookingDataSource>(BookingDataSource(Dio()))));
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  TextUtiles(title:'My Bookings',fontSize: 19,fontWeight: FontWeight.w500,colorTextStyle: Colors.black87,),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.zayteFateh,
      ),
      body: Obx(() {
        return RefreshIndicator(
          onRefresh: () async {
            await controller.fetchBookings();
          },
          child: controller.isLoading.value
              ? ListView( // 👈 نخليها ListView حتى يشتغل الـ RefreshIndicator
            physics: const AlwaysScrollableScrollPhysics(),
            children: const [
              SizedBox(
                height: 400,
                child: Center(child: CircularProgressIndicator()),
              ),
            ],
          )
              : controller.bookings.isEmpty
              ? ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: const [
              SizedBox(
                height: 400,
                child: Center(child: Text('Not found request.')),
              ),
            ],
          )
              : ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: 3.w, bottom: 20),
            children: [
              Padding(
                padding: EdgeInsets.only(left: 5.w, top: 5.w, bottom: 2.w),
                child: Row(
                  children: [
                    TextUtiles(
                      title: 'All :',
                      fontSize: 18,
                      colorTextStyle: Colors.black54,
                    ),
                  ],
                ),
              ),
              ...controller.bookings.map((booking) {
                final hall = booking.hall;
                final imageUrl = '${ApiConst.urlImage}${hall.hallImage}';

                return Padding(
                  padding: EdgeInsets.only(top: 2.w, left: 2.w, right: 2.w),
                  child: InkWell(
                    onTap: () {
                      controller.Pub_Id_Booking_request = booking.id;
                      controller.hall_booking_Price=booking.payment.amount.toString();
                      Get.to(() => BookingDetailsPage());
                    },
                    child: Container(
                      height: 25.w,
                      child: Card(
                        color: Colors.white,
                        margin: EdgeInsets.symmetric(
                            horizontal: 17, vertical: 3),
                        child: Padding(
                          padding: EdgeInsets.only(top: 2.5.w),
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(40),
                              child: Image.network(
                                imageUrl,
                                width: 60,
                                height: 77,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.image_not_supported,
                                    size: 40),
                              ),
                            ),
                            title: TextUtiles(
                              title: hall.name,
                              fontSize: 18,
                              colorTextStyle: Colors.black87,
                            ),
                            subtitle: Text(
                              '${booking.eventDate.split(' ')[0]}',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            trailing: Text(
                              booking.status,
                              style: TextStyle(
                                color: booking.status == 'confirmed'
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        );
      }),

      // body: Obx(() {
      //   if (controller.isLoading.value) {
      //     return const Center(child: CircularProgressIndicator());
      //   }
      //
      //   if (controller.bookings.isEmpty) {
      //     return const Center(child: Text('Not found request.'));
      //   }
      //
      //   return  RefreshIndicator(
      //     onRefresh: () async {
      //       await controller.fetchBookings();
      //     },
      //     child: Padding(
      //       padding: EdgeInsets.only(top: 3.w),
      //       child: Column(
      //         children: [
      //           // 👇 هذا ثابت ما يتحرك مع السحب
      //           Padding(
      //             padding: EdgeInsets.only(left: 5.w, top: 5.w, bottom: 2.w),
      //             child: Row(
      //               children: [
      //                 TextUtiles(
      //                   title: 'All :',
      //                   fontSize: 18,
      //                   colorTextStyle: Colors.black54,
      //                 )
      //               ],
      //             ),
      //           ),
      //
      //           // 👇 هذا اللي يتحرك فقط
      //           Expanded(
      //             child: ListView.builder(
      //               physics: BouncingScrollPhysics(),
      //               padding: EdgeInsets.only(bottom: 20),
      //               itemCount: controller.bookings.length,
      //               itemBuilder: (context, index) {
      //                 final booking = controller.bookings[index];
      //                 final hall = booking.hall;
      //                 final imageUrl = '${ApiConst.urlImage}${hall.hallImage}';
      //
      //                 return Padding(
      //                   padding: EdgeInsets.only(top: 2.w, left: 2.w, right: 2.w),
      //                   child: InkWell(
      //                     onTap: () {
      //                       controller.Pub_Id_Booking_request = booking.id;
      //                       print("controller.Pub_Id_Booking_request...");
      //                       print(controller.Pub_Id_Booking_request);
      //                       Get.to(() => BookingDetailsPage());
      //                     },
      //                     child: Container(
      //                       height: 25.w,
      //                       child: Card(
      //                         color: Colors.white,
      //                         margin: EdgeInsets.symmetric(horizontal: 17, vertical: 3),
      //                         child: Padding(
      //                           padding: EdgeInsets.only(top: 2.5.w),
      //                           child: ListTile(
      //                             leading: ClipRRect(
      //                               borderRadius: BorderRadius.circular(40),
      //                               child: Image.network(
      //                                 imageUrl,
      //                                 width: 60,
      //                                 height: 77,
      //                                 fit: BoxFit.cover,
      //                                 errorBuilder: (context, error, stackTrace) =>
      //                                 const Icon(Icons.image_not_supported, size: 40),
      //                               ),
      //                             ),
      //                             title: TextUtiles(
      //                               title: hall.name,
      //                               fontSize: 18,
      //                               colorTextStyle: Colors.black87,
      //                             ),
      //                             subtitle: Text(
      //                               '${booking.eventDate.split(' ')[0]}',
      //                               style: TextStyle(
      //                                 color: Colors.grey,
      //                                 fontWeight: FontWeight.bold,
      //                                 fontSize: 12,
      //                               ),
      //                             ),
      //                             trailing: Text(
      //                               booking.status,
      //                               style: TextStyle(
      //                                 color: booking.status == 'confirmed'
      //                                     ? Colors.green
      //                                     : Colors.red,
      //                                 fontWeight: FontWeight.w500,
      //                                 fontSize: 12,
      //                               ),
      //                             ),
      //                           ),
      //                         ),
      //                       ),
      //                     ),
      //                   ),
      //                 );
      //               },
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //   );
      //
      //   //   RefreshIndicator(
      //   //   onRefresh: () async {
      //   //     await controller.fetchBookings(); // تأكد من أن هذه الدالة موجودة في الكنترولر
      //   //   },
      //   //   child: Padding(
      //   //     padding:  EdgeInsets.only(top: 3.w),
      //   //     child: ListView(
      //   //       children: [
      //   //         Column(
      //   //           children: [
      //   //             Padding(
      //   //               padding:  EdgeInsets.only(left: 5.w,top: 5.w,bottom: 2.w),
      //   //               child: Row(
      //   //                 children: [
      //   //                   TextUtiles(title: 'All :',fontSize: 18,colorTextStyle: Colors.black54,)
      //   //                 ],
      //   //               ),
      //   //             ),
      //   //             Container(
      //   //               height: 90.h,
      //   //               child: ListView.builder(
      //   //                 physics: BouncingScrollPhysics(),
      //   //                 itemCount: controller.bookings.length,
      //   //                 itemBuilder: (context, index){
      //   //                   final booking = controller.bookings[index];
      //   //                   final hall = booking.hall;
      //   //                   final imageUrl = '${ApiConst.urlImage}'+'${hall.hallImage}'; // عدّل حسب رابط السيرفر الفعلي
      //   //
      //   //                   return
      //   //                     Padding(
      //   //                     padding:  EdgeInsets.only(top: 2.w,left: 2.w,right: 2.w),
      //   //                     child:
      //   //                     InkWell(
      //   //                       onTap: (){
      //   //                         controller.Pub_Id_Booking_request = booking.id;
      //   //                         print("controller.Pub_Id_Booking_request...");
      //   //                         print(controller.Pub_Id_Booking_request);
      //   //                         Get.to(() => BookingDetailsPage());
      //   //                       },
      //   //                       child: Container(
      //   //                        // color:AppColors.zayteFateh2,
      //   //                         height:25.w,
      //   //                         child: Card(
      //   //                           color: Colors.white,
      //   //                           margin:  EdgeInsets.symmetric(
      //   //                               horizontal: 17, vertical: 3),
      //   //                           child: Padding(
      //   //                             padding:  EdgeInsets.only(top: 2.5.w),
      //   //                             child: ListTile(
      //   //                               leading:
      //   //                               ClipRRect(
      //   //                                 borderRadius: BorderRadius.circular(40), // نصف العرض أو الارتفاع
      //   //                                 child: Image.network(
      //   //                                   imageUrl,
      //   //                                   width: 60,
      //   //                                   height: 77,
      //   //                                   fit: BoxFit.cover,
      //   //                                   errorBuilder: (context, error, stackTrace) =>
      //   //                                   const Icon(Icons.image_not_supported, size: 40),
      //   //                                 ),
      //   //                               ),
      //   //                                 title: TextUtiles(title:hall.name,fontSize: 18,colorTextStyle: Colors.black87),
      //   //                               subtitle: Text('${booking.eventDate.split(' ')[0]}',style: TextStyle(
      //   //                                 color: Colors.grey,
      //   //                                 fontWeight: FontWeight.bold,
      //   //                              fontSize:12
      //   //                               ),),
      //   //                               trailing: Text(
      //   //                                 booking.status,
      //   //                                 style: TextStyle(
      //   //                                   color: booking.status == 'confirmed'
      //   //                                       ? Colors.green
      //   //                                       : Colors.red,
      //   //                                   fontWeight: FontWeight.w500,
      //   //                                    fontSize: 12
      //   //                                 ),
      //   //                               ),
      //   //                             ),
      //   //                           ),
      //   //                         ),
      //   //                       ),
      //   //                     ),
      //   //                                               );
      //   //                 },
      //   //               ),
      //   //             ),
      //   //           ],
      //   //         ),
      //   //       ],
      //   //     ),
      //   //   ),
      //   // );
      // }),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 7.w, right: 8.w, bottom: 3.w),
        child: UserBottomNavigationBar(),
      ),
    );
  }
}
