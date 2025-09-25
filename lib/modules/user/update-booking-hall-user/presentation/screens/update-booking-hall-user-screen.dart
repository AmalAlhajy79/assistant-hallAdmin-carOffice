import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/update-booking-hall-user/presentation/controller/update-booking-hall-user-controller.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/core_components/button.dart';
import '../../../../../core/core_components/textUtiles.dart';
import '../controller/update-booking-hall-user-binding.dart';

class UpdateUserHallBooking extends StatelessWidget {
  UpdateUserHallBooking({Key? key}) : super(key: key);
  static const name = '/UpdateUserHallBooking';
  static final page = GetPage(
      name: name,
      page: () => UpdateUserHallBooking(),
      binding: UpdateBookingUserBinding()
  );
  final UpdateBookingUserController controller = Get.find<UpdateBookingUserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  TextUtiles(
          title: "update Booking",
          fontSize: 19.8,
          fontWeight: FontWeight.w400,
        ),
        backgroundColor: AppColors.zayteFateh,
        leading: IconButton(
          icon: Padding(
            padding:  EdgeInsets.only(left: 5.5.w),
            child: Icon(Icons.arrow_back_ios),
          ),
          onPressed: () => Get.back(),
        ) ,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Padding(
            //   padding: EdgeInsets.only(left: 7.w, right: 4.w, top: 10.5.w),
            //   child: Row(
            //     children: [
            //       IconButton(
            //         icon: Icon(Icons.arrow_back_ios),
            //         onPressed: () => Get.back(),
            //       ),
            //       SizedBox(width: 12.w),
            //       TextUtiles(
            //         title: "update Booking",
            //         fontSize: 19.8,
            //         fontWeight: FontWeight.w400,
            //       ),
            //     ],
            //   ),
            // ),
            SizedBox(height: 8.w),
            Padding(
              padding: EdgeInsets.only(left: 3.w, right: 3.w),
              child: Column(
                children: [
                  // حقل التاریخ أو المناسبة
                  Padding(
                    padding: EdgeInsets.only(top: 4.9.w,left: 3.w,right: 3.w),
                    child: TextFormField(
                      controller: controller.Write_occasion_Controller,
                      decoration: InputDecoration(
                        hintText: 'What is the occasion?',
                        filled: true,
                        fillColor: AppColors.gerysuggest,
                        hintStyle: TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w400),
                        contentPadding: EdgeInsets.only(top: 28.w, left: 4.w, right: 8.w),
                        border: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 6.w, right: 5.w, top: 7.5.w),
                    child: Row(
                      children: [
                        Icon(Icons.people_alt_outlined),
                        SizedBox(width: 2.w),
                        TextUtiles(title: "Number of people", fontSize: 19, fontWeight: FontWeight.w500),
                        SizedBox(width: 11.w),
                        Container(
                          height: 12.w,
                          width: 16.w,
                          color: Colors.white,
                          child: Center(
                            child: TextFormField(
                              controller: controller.guestCount,
                              keyboardType: TextInputType.number,
                              textAlignVertical: TextAlignVertical.center,
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                hintText: '0',
                                filled: true,
                                fillColor: AppColors.gerysuggest,
                                hintStyle: TextStyle(color: Colors.black87, fontSize: 14, fontWeight: FontWeight.w500),
                                enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                                border: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                              ),
                              style: TextStyle(fontSize: 15),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // اختيار التاريخ
                  Padding(
                    padding: EdgeInsets.only(left: 2.w, bottom: 10.w, top: 4.w),
                    child: ListTile(
                      leading: Icon(Icons.date_range, size: 28),
                      title: Obx(() => Text(
                        controller.selectedDate.value == null
                            ? "Select Date"
                            : controller.selectedDate.value!.toLocal().toString().split(' ')[0],
                        style: TextStyle(fontSize: 18),
                      )),
                      onTap: () async {
                        DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) controller.selectedDate.value = picked;
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.w),
            // زر التحديث في أسفل
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 7.w),
              child: ButtonScreen(
                title: 'update',
                onTap: () async {
                  await controller.updateBooking();
                  // print('jjjjjjjj');
                  // if (controller.status.value == 'true'){
                  //   showDialog(
                  //     context: context,
                  //     builder: (_) => AlertDialog(
                  //       title: Text('success booking'),
                  //       content: Text('The hall has been successfully booked.'),
                  //       actions: [
                  //         TextButton(
                  //           onPressed: () {
                  //             Navigator.of(context).pop();
                  //             Get.to(() => UserBookingHallListPage());
                  //           },
                  //           child: Text('ok'),
                  //         ),
                  //       ],
                  //     ),
                  //   );
                  // } else if (controller.status.value == 'false') {
                  //   showDialog(
                  //     context: context,
                  //     builder: (_) => AlertDialog(
                  //       title: Text('error'),
                  //       content: Text('error when update booking hall .'),
                  //       actions: [
                  //         TextButton(
                  //           onPressed: () => Get.back(),
                  //           child: Text('close'),
                  //         ),
                  //       ],
                  //     ),
                  //   );
                  // }
                },
                colorTextStyle: Colors.white,
                colorContainer: AppColors.zayteGamiq,
                fontSize: 19,
                height: 11.4.w,
                weight: 87.w,
                borderRadius: BorderRadius.all(Radius.zero),
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 30.w),
          ],
        ),
      ),
    );
  }
}

// class UpdateUserHallBooking extends StatelessWidget {
//    UpdateUserHallBooking({Key? key}) : super(key: key);
//    static const name = '/UpdateUserHallBooking';
//    static final page = GetPage(
//        name: name,
//        page: () => UpdateUserHallBooking(),
//        binding: UpdateBookingUserBinding()
//    );
//    final UpdateBookingUserController controller = Get.find<UpdateBookingUserController>();
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       body: ListView(
//         children: [
//           Column(
//             children: [
//               Padding(
//                 padding: EdgeInsets.only(left: 7.w, right: 4.w, top: 10.5.w),
//                 child: Row(
//                   children: [
//                     IconButton(
//                       icon: Icon(Icons.arrow_back_ios),
//                       onPressed: () => Get.back(), //controller.previousMonth(),
//                     ),
//                     SizedBox(
//                       width:12.w,
//                     ),
//                     TextUtiles(
//                         title: "update Booking",
//                         fontSize: 19.8,
//                         fontWeight: FontWeight.w400),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 8.w,),
//               Padding(
//                 padding:  EdgeInsets.only(left: 3.w),
//                 child: Container(
//                   height: 154.w,
//                   child: ListView(
//                     children: [
//                       // // Date Picker
//                       // Padding(
//                       //   padding: EdgeInsets.only(left: 4.w,bottom: 10.w),
//                       //   child: ListTile(
//                       //     leading: Icon(Icons.date_range,size: 28,),
//                       //     title: Obx(() => Text(controller.selectedDate.value == null
//                       //         ? "Select Date"
//                       //         : "${controller.selectedDate.value!.toLocal()}"
//                       //         .split(' ')[0],style: TextStyle(fontSize: 18),)),
//                       //     onTap: () async {
//                       //       DateTime? picked = await showDatePicker(
//                       //         context: context,
//                       //         initialDate: DateTime.now(),
//                       //         firstDate: DateTime.now(),
//                       //         lastDate: DateTime(2100),
//                       //       );
//                       //       if (picked != null) controller.selectedDate.value = picked;
//                       //     },
//                       //   ),
//                       // ),
//                       // Padding(
//                       //   padding:EdgeInsets.only(left:8.w, right: 8.w, top: 2.5.w),
//                       //   child: TextUtiles(title: 'Enter your occasion :',fontSize: 17),
//                       // ),
//                       Padding(
//                         padding:
//                         EdgeInsets.only(left: 1.w, right: 8.w, top: 4.9.w),
//                         child:
//                         Padding(
//                           padding: EdgeInsets.only(left: 6.w, right: 3.w),
//                           child: TextFormField(
//                             controller: controller.Write_occasion_Controller,
//                             decoration: InputDecoration(
//                               hintText: 'What is the occasion?',
//                               filled: true,
//                               fillColor: AppColors.gerysuggest,
//                               hintStyle: TextStyle(
//                                   color: Colors.black87,
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.w400),
//
//                               contentPadding: EdgeInsets.only(
//                                   top: 28.w, left: 4.w, right: 8.w),
//                               enabledBorder: OutlineInputBorder(
//                                 // borderRadius: BorderRadius.circular(30.0), // حواف دائرية
//                                 borderSide: BorderSide(
//                                     color:
//                                     Colors.transparent), // لا يظهر الخط
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 // borderRadius: BorderRadius.circular(30.0), // حواف دائرية
//                                 borderSide: BorderSide(
//                                     color:
//                                     Colors.transparent), // لا يظهر الخط
//                               ),
//                               border: OutlineInputBorder(
//                                 //  borderRadius: BorderRadius.circular(30.0), // حواف دائرية
//                                 borderSide: BorderSide(
//                                     color:
//                                     Colors.transparent), // لا يظهر الخط
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding:
//                         EdgeInsets.only(left: 6.w, right: 5.w, top: 7.5.w),
//                         child: Row(
//                           children: [
//                             Icon(Icons.people_alt_outlined),
//                             SizedBox(width: 2.w),
//                             TextUtiles(
//                               title: "Number of people",
//                               fontSize: 19,
//                               fontWeight: FontWeight.w500,
//                             ),
//                             SizedBox(width: 11.w),
//                             Container(
//                               height: 12.w,
//                               width: 16.w,
//                               color: Colors.white,
//                               child: Center(
//                                     child: TextFormField(
//                                       keyboardType: TextInputType.number,
//                                       controller:controller.guestCount,
//                                       textAlignVertical: TextAlignVertical.center,
//                                       textAlign: TextAlign.center,
//                                       decoration: InputDecoration(
//                                         hintText: '0',
//                                         filled: true,
//                                         fillColor: AppColors.gerysuggest,
//                                         hintStyle: TextStyle(
//                                           color: Colors.black87,
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                         enabledBorder: OutlineInputBorder(
//                                           borderSide:
//                                           BorderSide(color: Colors.transparent),
//                                         ),
//                                         focusedBorder: OutlineInputBorder(
//                                           borderSide:
//                                           BorderSide(color: Colors.transparent),
//                                         ),
//                                         border: OutlineInputBorder(
//                                           borderSide:
//                                           BorderSide(color: Colors.transparent),
//                                         ),
//                                       ),
//                                       style: TextStyle(fontSize: 15),
//                                     ),
//                                   )
//
//                             ),
//                           ],
//                         ),
//                       ),
//                       // Date Picker
//                       Padding(
//                         padding: EdgeInsets.only(left: 2.w,bottom: 10.w,top: 4.w),
//                         child: ListTile(
//                           leading: Icon(Icons.date_range,size: 28,),
//                           title: Obx(() => Text(controller.selectedDate.value == null
//                               ? "Select Date"
//                               : "${controller.selectedDate.value!.toLocal()}"
//                               .split(' ')[0],style: TextStyle(fontSize: 18),)),
//                           onTap: () async {
//                             DateTime? picked = await showDatePicker(
//                               context: context,
//                               initialDate: DateTime.now(),
//                               firstDate: DateTime.now(),
//                               lastDate: DateTime(2100),
//                             );
//                             if (picked != null) controller.selectedDate.value = picked;
//                           },
//                         ),
//                       ),
//                       Padding(
//                         padding:
//                         EdgeInsets.only(left: 7.1.w, right: 9.w, top: 15.w),
//                         child:
//                         ButtonScreen(
//                           title: 'update',
//                           onTap: () async{
//
//                            await controller.updateBooking();
//                             if(controller.status=='true'){
//                               showDialog(
//                                 context: context,
//                                 builder: (_) => AlertDialog(
//                                   title: Text('success booking'),
//                                   content: Text('The hall has been successfully booked.'),
//                                   actions: [
//                                     TextButton(
//                                       onPressed: () {
//                                         Navigator.of(context).pop();
//                                         Get.to(() => UserBookingHallListPage());
//                                         // Get.to(UserBookingHallListPage());
//                                       },
//                                       child: Text('okً'),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             };
//                             if(controller.status=='false'){
//                               showDialog(
//                                 context: context,
//                                 builder: (_) => AlertDialog(
//                                   title: Text('error'),
//                                   content: Text('error when booking hall .'),
//                                   actions: [
//                                     TextButton(
//                                       onPressed: () => Get.back(),
//                                       child: Text('close'),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             }
//                           },
//                           colorTextStyle: Colors.white,
//                           colorContainer: AppColors.zayteGamiq,
//                           fontSize: 19,
//                           height: 11.4.w,
//                           weight: 87.w,
//                           borderRadius: BorderRadius.all(Radius.zero),
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
