import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/My-requests-CarOffice/presentation/controller/user-message-carOffice-binding.dart';
import 'package:hall_gradition/modules/user/view-Mydatails-request-carOffice-forUser/presentation/screens/view-Mydatails-request-carOffice-screen.dart';
import '../../data/data_source/user-Message-CarOffice-datasource.dart';
import '../controller/user-Message-CarOffice-controller.dart';

class UserMyRequestCarOfficeScreen extends StatelessWidget {
  static const name = '/UserMessageCarOfficeScreen';
  static final page = GetPage(
      name: name, page: () => UserMyRequestCarOfficeScreen(), binding: ViewMyRequestsUserBinding());
  Dio dio = Dio();
  @override
  Widget build(BuildContext context) {
    final MyRequestsUserBookingController controller = Get.put(MyRequestsUserBookingController(dataSource: BookingRemoteDataSource(dio: dio)));
    return Scaffold(
       appBar: AppBar(
         title: Text(
            'My requests',
             style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
             ),
         leading: IconButton(
           onPressed: () => Get.back(),
           icon:  Padding(
             padding:  EdgeInsets.only(left: 5.5.w),
             child: Icon(Icons.arrow_back_ios, size: 20),
           ),
         ),
         backgroundColor: AppColors.zayteFateh,
            ),
      body: Column(
        children: [

          Obx(() {
            if (controller.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            } else if (controller.errorMessage.isNotEmpty) {
              return Center(child: Text('Error: ${controller.errorMessage}'));
            } else if (controller.bookings.isEmpty) {
              return Padding(
                padding:  EdgeInsets.only(top: 59.w),
                child: Text('No bookings available.'),
              );
            } else {
              return RefreshIndicator(
                onRefresh: () async {
                  await controller.fetchBookings();
                },
                child: Padding(
                  padding:  EdgeInsets.only(top: 4.w),
                  child: Container(
                    height: 130.w,
                    padding: EdgeInsets.only(left: 3.w, right: 3.w),
                    child: ListView.builder(
                      itemCount: controller.bookings.length,
                      itemBuilder: (context, index) {
                        final booking = controller.bookings[index];
                        return Padding(
                          padding:  EdgeInsets.only(bottom: 1.w),
                          child: InkWell(
                            onTap: (){
                              controller.booking_request_Id=controller.bookings[index].bookingId;
                              Get.toNamed(ViewMydatailsRequestCarOfficeScreen.name);
                            },
                            child: Container(
                              height: 28.w,
                              child: Card(
                                color: Colors.white,
                                child: Center(
                                  child: ListTile(
                                    leading: booking.userImage.isNotEmpty
                                        ? CircleAvatar(maxRadius: 30,
                                      backgroundImage: NetworkImage(
                                       ApiConst.urlImage+ "${booking.userImage}",
                                      ),
                                    )
                                        : Icon(Icons.person),
                                    title: TextUtiles(title:booking.userName,fontSize: 18,),
                                    subtitle: Text(
                                        'Date: ${booking.bookingDate.toLocal().toString().split(' ')[0]}'),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            }
          })
        ],
      ),
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsets.only(left: 2.w, right: 2.w, bottom: 4.w),
      //   child: UserCarOfficeNavigationBar(),
     // ),
    );
  }
}
