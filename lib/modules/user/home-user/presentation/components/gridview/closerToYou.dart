
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/controller/nearby-hall-user-controller.dart';

import '../../../../../../core/consts/api_const.dart';
import '../../../../../../core/core_components/rating.dart';
import '../../../../../../core/core_components/textUtiles.dart';
import '../../../data/data_source/nearby-hall-user-dataSource.dart';

class CloserToYou extends StatelessWidget {
  CloserToYou({Key? key}) : super(key: key);



  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
    final controller = Get.put(HallsController(
      dataSource: HallsRemoteNearbyDataSource(
        dio: Dio(),
        token: token,
      ),
    ));
    return Padding(
      padding: EdgeInsets.only(left: 5.w, right: 7.w, top: 2.5.w),
      child: Container(
        height: 62.w,
        width: 90.w,
        color: Colors.white70,
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage.isNotEmpty) {
            return Center(child: Text(controller.errorMessage.value));
          }

          if (controller.halls.isEmpty) {
            return const Center(child: Text('لا توجد صالات حاليًا'));
          }

          return RefreshIndicator(
            onRefresh: () async => controller.fetchHalls(),
            child: GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: 1.w),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 1.w,
                mainAxisSpacing: 2.w,
                mainAxisExtent: 192,
              ),
              itemCount:controller.halls.length,
              itemBuilder: (context, index) {
                final hall = controller.halls[index]; // مثال: بيانات من النموذج
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 1.w),
                  child: InkWell(
                    onTap: () {
                    //  Get.toNamed(BothDetailsJoysReHallScreen.name);
                    },
                    child: Stack(
                      alignment: Alignment.topLeft,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            color: Colors.grey.shade200, // خلفية خفيفة دائمًا
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(9),
                            child: hall.hallImage != null && hall.hallImage!.isNotEmpty
                                ?

                            Image.network(
                              '${ApiConst.urlImage}image/${hall.hallImage!}',
                              fit: BoxFit.cover,
                              // headers: {
                              //   'ngrok-skip-browser-warning': 'true',
                              // },
                              width: double.infinity,
                              height: double.infinity,
                              errorBuilder: (context, error, stackTrace) {
                                return _buildIconPlaceholder();
                              },
                            )
                                : _buildIconPlaceholder(),
                          ),
                        ),

                        // Positioned(
                        //   left: 1.2.w,
                        //   top: 1.w,
                        //   child: InkWell(
                        //     onTap: () {},
                        //     child: Container(
                        //       height: 6.w,
                        //       width: 6.w,
                        //       decoration: BoxDecoration(
                        //         color: Colors.grey.shade200,
                        //         shape: BoxShape.circle,
                        //       ),
                        //       child: Icon(Icons.favorite_border, size: 4.w),
                        //     ),
                        //   ),
                        // ),
                        Positioned(
                          bottom: 2.w,
                          left: 2.5.w,
                          right: 2.5.w,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(140),
                              borderRadius: BorderRadius.circular(9),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextUtiles(
                                      title: hall.name ?? 'hall name',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),

                                   // SizedBox(width: 1.w,),
                                  ],
                                ),
                                // SizedBox(height: 8),
                                // LinearProgressIndicator(
                                //   value: hall.similarity / 100,
                                //   backgroundColor: Colors.grey.shade300,
                                //   color: Colors.green,
                                // ),
                                SizedBox(height:1.5.w),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: '${hall.similarity.toStringAsFixed(1)} % ',
                                            style: TextStyle(
                                              color:Colors.green,
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          TextSpan(
                                            text: ' Match',
                                            style: TextStyle(
                                              color:  AppColors.zayteGamiq,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                  ],
                                ),
                                SizedBox(height: 1,),
                                RatingContainer(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}

Widget _buildIconPlaceholder() {
  return Center(
    child: Icon(
      Icons.meeting_room,
      size: 155, // يمكن تعديله حسب الحاجة
      color: Colors.grey,
    ),
  );
}



// import 'package:dio/dio.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
//
// import '../../../../../../core/core_components/rating.dart';
// import '../../../../../../core/core_components/textUtiles.dart';
// import '../../../../both-joys-And-relievedHall/joys-And-relieved-details/presentation/screens/joys-relieved-details-screen.dart';
// import '../../../../nearby-hall-user/data/nearby-hall-user-dataSource.dart';
// import '../../../../nearby-hall-user/presentation/controller/nearby-hall-user-controller.dart';
//
// class CloserToYou extends StatelessWidget {
//    CloserToYou({Key? key}) : super(key: key);
//   final controller = Get.put(HallsController(
//     dataSource: HallsRemoteNearbyDataSource(
//       dio: Dio(),
//       token: '1|5xflO6SoDJhODv9ptBzejRHUToHT7oIDdNaeDwpW7c3e98c8',
//     ),
//   ));
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(left: 5.w, right: 7.w, top: 2.5.w),
//       child: Container(
//         height: 62.w,
//         width: 90.w,
//         color: Colors.white70,
//         child: ListView(
//           children: [
//             GridView.builder(
//               physics: NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 1.w,
//                   mainAxisSpacing: 2.w,
//                   childAspectRatio: 1,
//                   mainAxisExtent: 165),
//               itemCount: 2,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: EdgeInsets.only(right: 1.w, left: 1.w),
//                   child: InkWell(
//                     onTap: () {
//                       Get.toNamed(BothDetailsJoysReHallScreen.name);
//                     },
//                     child:
//                     Stack(
//                       alignment: Alignment.topLeft,
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.all(Radius.circular(9)),
//                             image: DecorationImage(
//                               image: AssetImage('assets/images/hall1.jpg'),
//                               // استبدل بالصور المناسبة
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                           left: 1.2.w,
//                           top: 1.w,
//                           child: InkWell(
//                             onTap: () {},
//                             child: Container(
//                               height: 6.w,
//                               width: 6.w,
//                               decoration: BoxDecoration(
//                                 color: Colors.grey.shade200,
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Icon(
//                                 Icons.favorite_border,
//                                 size: 4.w,
//                               ),
//                             ),
//                           ),
//                         ),
//                         Positioned(
//                           bottom: 2.w,
//                           left: 2.5.w,
//                           right: 2.5.w,
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: Colors.white.withAlpha(140),
//                               borderRadius:
//                                   BorderRadius.all(Radius.circular(9)),
//                             ),
//                             padding: EdgeInsets.all(8),
//                             child: Column(
//                               children: [
//                                 Row(
//                                   children: [
//                                     TextUtiles(
//                                         title: "Al-Amin Hall",
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w400),
//                                   ],
//                                 ),
//                                 RatingContainer(),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//
//
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//
//       ),
//     );
//   }
// }
