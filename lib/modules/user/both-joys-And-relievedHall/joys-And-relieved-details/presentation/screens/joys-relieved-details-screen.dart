import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/booking/presentation/screens/Booking-UserScreen.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/screens/homeScreen-user.dart';
import 'package:hall_gradition/modules/user/inquiry/presentation/screens/send-and-view-user-inquiry.dart';
import 'package:photo_view/photo_view.dart';
import '../../../../../../core/core_components/app_scaffold.dart';
import '../../../../../../core/core_components/button.dart';
import '../../../../../../core/core_components/navBar-user-hall.dart';
import '../../../../home-user/presentation/controller/home-user-controller.dart';
import '../../../../joys-hall/services-hall/services-joys-hall/presentation/screens/Joys-Hall-Services-screen.dart';
import '../../../../relieved-hall/services-hall/services-releved-hall/presentation/screens/relieved-hall.dart';
import '../../../services-hall/services-both-Jo-Re-hall/presentation/screens/services-both-Jo-Re-screen.dart';
import '../../data/models/details-oneHall-model.dart';
import '../../data/models/show-hall-price-model.dart';
import '../components/view-rating-onHall-details.dart';
import '../controller/both-joys-relieved-detail-pinding.dart';
import '../controller/both-joys-relived-details-controller.dart';
import '../controller/show-hall-price-controller.dart';
import 'joys-or-relevied-photo-screen.dart';
import 'joys-or-relevied-viedio-screen.dart';
import 'joys-reliev-details-photo.dart';
import 'joys-reliev-details-video.dart';
class BothDetailsJoysReHallScreen extends GetView<BothDetailsJoysReHallController> {
  static const name = '/BothDetailsJoysReHallScreen';
  static final page = GetPage(
    name: name,
    page: () => BothDetailsJoysReHallScreen(),
    binding: BothDetailsJoysReHallBinding(),
  );

  // متغير يحمل الصورة المعالجة بعد التصفية
  final Rx<Uint8List?> filteredImageBytes = Rx<Uint8List?>(null);

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    HomeUserController homeUserController = Get.put(HomeUserController());

    final HallPriceController hallPriceController = Get.put(HallPriceController());

    return AppScaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        } else {
          ViewDetailsOneHallModel hall = controller.hallDetails.value;

          // ✅ تحميل الأسعار بعد اكتمال بناء الواجهة
          WidgetsBinding.instance.addPostFrameCallback((_) {
            hallPriceController.loadHallPrices(hall.id!.toInt(), '${hall.type}');
          });

          var typeHall = hall.type;

          return Container(
            child: Column(
              children: [
                /// ========== الهيدر ==========
                Padding(
                  padding: EdgeInsets.only(left: 3.5.w, top: 3.4.w, right: 4.w, bottom: 1.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Get.to(HomeUserScreen()),
                        icon: const Icon(Icons.arrow_back_ios),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextUtiles(
                            title: hall.name.toString(),
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                          Rating_ViewOneHall_Container(),
                        ],
                      ),
                      CircleAvatar(
                        backgroundImage: hall.hallImage != null
                            ? NetworkImage(ApiConst.urlImage + hall.hallImage!)
                            : null,
                        child: hall.hallImage == null ? Container() : null,
                      ),
                    ],
                  ),
                ),

                /// ========== التفاصيل + الصورة ==========
                Container(
                  child: Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 4.w, right: 5.w),
                        child: Container(
                          height: 135.w,
                          width: mq.width,
                          child: Stack(
                            children: [
                              /// الخلفية البيضاء
                              Container(
                                height: 127.w,
                                width: mq.width,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(6.w),
                                    bottomRight: Radius.circular(6.w),
                                  ),
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey, width: 0.5),
                                ),
                              ),

                              /// المحتوى الرئيسي (ListView)
                              ListView(
                                children: [
                                  /// ========== صورة القاعة ==========
                                  Container(
                                    height: 128.w,
                                    width: mq.width,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(6.w),
                                        bottomRight: Radius.circular(6.w),
                                      ),
                                      color: Colors.white,
                                      border: Border.all(color: Colors.grey, width: 0.5),
                                    ),
                                    child: ListView(
                                      children: [
                                        Column(
                                          children: [
                                            SizedBox(height: 1.w),

                                            /// صورة مكبرة عند الضغط
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: 2.w),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    height: 40.w,
                                                    width: mq.width * 0.85,
                                                    child: hall.hallImage != null
                                                        ? GestureDetector(
                                                      onTap: () {
                                                        Navigator.of(context).push(
                                                          MaterialPageRoute(
                                                            builder: (_) => Scaffold(
                                                              appBar: AppBar(backgroundColor: Colors.black),
                                                              body: PhotoView(
                                                                imageProvider: NetworkImage(
                                                                  ApiConst.urlImage + '${hall.hallImage}',
                                                                ),
                                                                minScale: PhotoViewComputedScale.contained,
                                                                maxScale: PhotoViewComputedScale.covered * 3,
                                                                initialScale: PhotoViewComputedScale.contained,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                      child: Image.network(
                                                        ApiConst.urlImage + '${hall.hallImage}',
                                                        fit: BoxFit.cover,
                                                      ),
                                                    )
                                                        : Container(color: AppColors.white),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            SizedBox(height: 3.w),

                                            /// نوع القاعة
                                            infoRow(Icons.house_siding_rounded,
                                                hall.type == 'both'
                                                    ? "A hall for both Joys and Sorrows."
                                                    : "A hall for ${hall.type}"),

                                            /// الموقع
                                            infoRow(Icons.place_outlined, hall.location.toString()),

                                            /// السعة
                                            infoRow(Icons.people_alt_rounded, "${hall.capacity} person"),

                                            /// الهاتف
                                            infoRow(Icons.phone_outlined, hall.contact.toString()),

                                            /// الحالة (مفتوحة)
                                            infoRow(Icons.access_time, "open now", color: Colors.green.withAlpha(170)),

                                            SizedBox(height: 4.w),

                                            /// السعر + الأحداث المتاحة
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: 5.w),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  /// ✅ أسعار القاعة
                                                  buildPriceBox(hall, hallPriceController),

                                                  /// الأحداث المتاحة
                                                  buildEventsBox(),
                                                ],
                                              ),
                                            ),

                                            SizedBox(height: 3.7.w),

                                            /// أزرار الصور - الفيديو - الخدمات
                                            buildMediaButtons(typeHall, homeUserController),

                                            SizedBox(height: 3.5.w),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: 3.7.w),

                                  /// أزرار الحجز
                                  buildBookingButtons(),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                /// شريط التنقل السفلي
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.w),
                  child: UserNavigBarHallDetails(),
                ),
              ],
            ),
          );
        }
      }),
    );
  }

  /// 🔹 ويدجت مختصر لعرض المعلومات مع أيقونة
  Widget infoRow(IconData icon, String text, {Color? color}) {
    return Padding(
      padding: EdgeInsets.only(left: 4.w, bottom: 2.5.w),
      child: Row(
        children: [
          Icon(icon, size: 21),
          SizedBox(width: 3.w),
          TextUtiles(
            title: text,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            colorTextStyle: color ?? Colors.black87.withAlpha(170),
          ),
        ],
      ),
    );
  }

  /// 🔹 صندوق الأسعار
  Widget buildPriceBox(
      ViewDetailsOneHallModel hall, HallPriceController hallPriceController) {

    // دالة لتحويل السعر لأي نوع إلى double بطريقة آمنة
    double parsePrice(dynamic value) {
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    // دالة لبناء صفوف الأسعار مع اللاحقة المناسبة
    List<Widget> buildRows(List prices, String suffix) {
      return prices.map((price) {
        return Row(
          children: [
            TextUtiles(
              title:"${price.guestCount} $suffix:",
              fontWeight: FontWeight.w400,
              fontSize: 12.2,
            ),
            SizedBox(width: 1.w),
            Expanded(
              child: TextUtiles(
                title:"${parsePrice(price.price).toStringAsFixed(1)} \$",
                fontWeight: FontWeight.w600,
                fontSize: 12.2,
              ),
            ),
          ],
        );
      }).toList();
    }

    return Stack(
      children: [
        // صندوق العنوان
        Container(
          height: 27.w,
          width: 34.w,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(2.w),
          ),
          child: Padding(
            padding: EdgeInsets.only(left: 9.w, top: 1.w),
            child: TextUtiles(
              title: "Price",
              fontWeight: FontWeight.w500,
              fontSize: 13.8,
            ),
          ),
        ),
        // صندوق الأسعار
        Positioned(
          bottom: 0,
          child: Container(
            height: 20.w,
            width: 34.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(2.w),
              border: Border.all(color: Colors.grey, width: 0.5),
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 2.5.w, top: 1.6.w, right: 2.w),
              child: Obx(() {
                if (hallPriceController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                List<Widget> widgets = [];

                // عرض أسعار الساعات إذا كان موجود
                if (hall.type == "sorrows" || hall.type == "both") {
                  widgets.addAll(buildRows(hallPriceController.hourPrices, "hours"));
                }

                // عرض أسعار الكروت إذا كان موجود
                if (hall.type == "joys" || hall.type == "both") {
                  widgets.addAll(buildRows(hallPriceController.cardPrices, "card"));
                }

                if (widgets.isEmpty) {
                  return Center(
                    child: TextUtiles(
                      title: "No prices available",
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                    ),
                  );
                }

                return ListView(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ...widgets,
                        SizedBox(height: 1.w),
                      ],
                    ),
                  ],
                );
              }),
            ),
          ),
        ),
      ],
    );
  }

  // Widget buildPriceBox(
  //     ViewDetailsOneHallModel hall, HallPriceController hallPriceController) {
  //   return Stack(
  //     children: [
  //       Container(
  //         height: 27.w,
  //         width: 34.w,
  //         decoration: BoxDecoration(
  //           color: Colors.grey.shade300,
  //           borderRadius: BorderRadius.circular(2.w),
  //         ),
  //         child: Padding(
  //           padding: EdgeInsets.only(left: 9.w, top: 1.w),
  //           child: TextUtiles(
  //               title: "Price", fontWeight: FontWeight.w500, fontSize: 13.8),
  //         ),
  //       ),
  //       Positioned(
  //         bottom: 0,
  //         child: Container(
  //           height: 20.w,
  //           width: 34.w,
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(2.w),
  //             border: Border.all(color: Colors.grey, width: 0.5),
  //           ),
  //           child: Padding(
  //             padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.w),
  //             child: Obx(() {
  //               if (hallPriceController.isLoading.value) {
  //                 return const Center(child: CircularProgressIndicator());
  //               }
  //
  //               final allPrices = [
  //                 ...hallPriceController.hourPrices,
  //                 ...hallPriceController.cardPrices
  //               ];
  //
  //               if (allPrices.isEmpty) {
  //                 return Center(
  //                   child: TextUtiles(
  //                       title: "No prices available",
  //                       fontWeight: FontWeight.w400,
  //                       fontSize: 12),
  //                 );
  //               }
  //
  //               return ListView.builder(
  //                 itemCount: allPrices.length,
  //                 shrinkWrap: true,
  //                 physics: const BouncingScrollPhysics(),
  //                 itemBuilder: (context, index) {
  //                   final price = allPrices[index];
  //                   return
  //                     Row(
  //                     children: [
  //                       Expanded(
  //                         child: TextUtiles(
  //                           title: "${price.guestCount}",
  //                           fontWeight: FontWeight.w400,
  //                           fontSize: 10,
  //                          // overflow: TextOverflow.ellipsis,
  //                         ),
  //                       ),
  //                       SizedBox(width:0.1.w),
  //                       TextUtiles(
  //                         title: "${price.price}\$ (${price.type})",
  //                         fontWeight: FontWeight.w600,
  //                         fontSize: 10,
  //                       ),
  //                     ],
  //                   );
  //                 },
  //               );
  //             }),
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  //
  //     Stack(
  //     children: [
  //       Container(
  //         height: 27.w,
  //         width: 32.w,
  //         decoration: BoxDecoration(
  //           color: Colors.grey.shade300,
  //           borderRadius: BorderRadius.circular(2.w),
  //         ),
  //         child: Padding(
  //           padding: EdgeInsets.only(left: 9.w, top: 1.w),
  //           child: TextUtiles(
  //               title: "Price", fontWeight: FontWeight.w500, fontSize: 13.8),
  //         ),
  //       ),
  //       Positioned(
  //         bottom: 0,
  //         child: Container(
  //           height: 20.w,
  //           width: 32.w,
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(2.w),
  //             border: Border.all(color: Colors.grey, width: 0.5),
  //           ),
  //           child: Padding(
  //             padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.w),
  //             child: Obx(() {
  //               if (hallPriceController.isLoading.value) {
  //                 return const Center(child: CircularProgressIndicator());
  //               }
  //
  //               final allPrices = [
  //                 ...hallPriceController.hourPrices,
  //                 ...hallPriceController.cardPrices
  //               ];
  //
  //               if (allPrices.isEmpty) {
  //                 return Center(
  //                   child: TextUtiles(
  //                       title: "No prices available",
  //                       fontWeight: FontWeight.w400,
  //                       fontSize: 12),
  //                 );
  //               }
  //
  //               return ListView.builder(
  //                 itemCount: allPrices.length,
  //                 shrinkWrap: true,
  //                 physics: const BouncingScrollPhysics(),
  //                 itemBuilder: (context, index) {
  //                   final price = allPrices[index];
  //                   return Row(
  //                     children: [
  //                       Expanded(
  //                         child: TextUtiles(
  //                           title: "${price.guestCount} guests:",
  //                           fontWeight: FontWeight.w400,
  //                           fontSize: 12,
  //                         ),
  //                       ),
  //                       SizedBox(width: 1.w),
  //
  //                       Expanded(
  //                         child: TextUtiles(
  //                           title: "${price.price} \$ (${price.type})",
  //                           fontWeight: FontWeight.w600,
  //                           fontSize: 12,
  //                         ),
  //                       ),
  //                     ],
  //                   );
  //                 },
  //               );
  //             }),
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  /// 🔹 صندوق الأحداث المتاحة
  Widget buildEventsBox() {
    return Stack(
      children: [
        Container(
          height: 27.w,
          width: 45.w,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(2.w),
          ),
          child: Padding(
            padding: EdgeInsets.only(left: 9.w, top: 1.w),
            child: TextUtiles(title: "Available events", fontWeight: FontWeight.w500, fontSize: 13.8),
          ),
        ),
        Positioned(
          bottom: 0,
          child: Container(
            height: 20.w,
            width: 45.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(2.w),
              border: Border.all(color: Colors.grey, width: 0.5),
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 3.5.w, top: 1.6.w),
              child: Obx(() {
                final events = controller.hallDetails.value.events;
                if (events == null || events.isEmpty) {
                  return Center(
                    child: TextUtiles(title: "No events", fontWeight: FontWeight.w400, fontSize: 12),
                  );
                }
                return
                  ListView(
                    children: [
                      Column(
                      children: events.map((event) {
                        return Row(
                          children: [
                            TextUtiles(title: ".", fontWeight: FontWeight.w900, fontSize: 13),
                            SizedBox(width: 2.w),
                            TextUtiles(title: event, fontWeight: FontWeight.w400, fontSize: 12),
                          ],
                        );
                      }).toList(),
                                      ),
                    ],
                  );
              }),
            ),
          ),
        ),
      ],
    );
  }

  /// 🔹 أزرار الصور - الفيديو - الخدمات
  Widget buildMediaButtons(String? typeHall, HomeUserController homeUserController) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.2.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          /// الصور
          Expanded(
            child: ButtonScreen(
              title: 'Photo',
              onTap: () {
                controller.fetchEventImages(homeUserController.hallId_pub);
                typeHall != null && (typeHall == 'joys' || typeHall == 'sorrows')
                    ? Get.toNamed(PhotoJoysOrReleviedScreen.name)
                    : Get.toNamed(BothRe_JoysHallPhotoScreen.name);
              },
              colorTextStyle: Colors.black,
              colorContainer: Colors.grey.shade300,
              fontSize: 13.4,
              height: 8.7.w,
              borderRadius: const BorderRadius.all(Radius.circular(7)),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 2.4.w),

          /// الفيديو
          Expanded(
            child: ButtonScreen(
              title: 'Video',
              onTap: () {
                controller.fetchEventVideos(homeUserController.hallId_pub);
                typeHall != null && (typeHall == 'joys' || typeHall == 'sorrows')
                    ? Get.toNamed(VedioJoysOrReleviedScreen.name)
                    : Get.toNamed(BothRe_JoysHallVideoScreen.name);
              },
              colorTextStyle: Colors.black,
              colorContainer: Colors.grey.shade300,
              fontSize: 13.4,
              height: 9.8.w,
              borderRadius: const BorderRadius.all(Radius.circular(7)),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 2.4.w),

          /// الخدمات
          Expanded(
            child: ButtonScreen(
              title: 'Service',
              onTap: () {
                typeHall != null && typeHall == 'joys'
                    ? Get.toNamed(JoysHallServicesScreen.name)
                    : typeHall != null && typeHall == 'both'
                    ? Get.toNamed(BothRe_JoysHallServicesScreen.name)
                    : Get.toNamed(RelievedHallServicesScreen.name);
              },
              colorTextStyle: Colors.black,
              colorContainer: Colors.grey.shade300,
              fontSize: 13.4,
              height: 9.8.w,
              borderRadius: const BorderRadius.all(Radius.circular(7)),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 أزرار الحجز
  Widget buildBookingButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.2.w, vertical: 0.5.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          /// حجز معاينة
          Expanded(
            child: ButtonScreen(
              title: 'Booking a viewing',
              onTap: () => Get.toNamed(ChatUserScreen.name),
              colorTextStyle: Colors.white,
              colorContainer: AppColors.zayteGamiq,
              fontSize: 14.5,
              height: 10.w,
              borderRadius: const BorderRadius.all(Radius.circular(7)),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 2.4.w),

          /// حجز مباشر
          Expanded(
            child: ButtonScreen(
              title: 'Booking now',
              onTap: () => Get.toNamed(BookingUserScreen.name),
              colorTextStyle: Colors.white,
              colorContainer: AppColors.zayteGamiq,
              fontSize: 14.5,
              height: 10.w,
              borderRadius: const BorderRadius.all(Radius.circular(7)),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// class BothDetailsJoysReHallScreen
//     extends GetView<BothDetailsJoysReHallController> {
//   static const name = '/BothDetailsJoysReHallScreen';
//   static final page = GetPage(
//       name: name,
//       page: () => BothDetailsJoysReHallScreen(),
//       binding: BothDetailsJoysReHallBinding());
//
//   // متغير يحمل الصورة المعالجة بعد التصفية
//   final Rx<Uint8List?> filteredImageBytes = Rx<Uint8List?>(null);
//
//   @override
//   Widget build(BuildContext context) {
//     var mq = MediaQuery.of(context).size;
//     HomeUserController homeUserController = Get.put(HomeUserController());
//
//     final HallPriceController hallPriceController =
//     Get.put(HallPriceController());
//
//     return AppScaffold(
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: CircularProgressIndicator());
//         } else if (controller.errorMessage.isNotEmpty) {
//           return Center(child: Text(controller.errorMessage.value));
//         } else {
//           ViewDetailsOneHallModel hall = controller.hallDetails.value;
//
//           // ✅ الحل: استدعاء تحميل الأسعار بعد انتهاء build cycle
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             hallPriceController.loadHallPrices(
//                 hall.id!.toInt(), '${hall.type.toString()}');
//           });
//
//           var typeHall = controller.hallDetails.value.type;
//           return Container(
//             child: Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(
//                       left: 3.5.w, top: 3.4.w, right: 4.w, bottom: 1.w),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       IconButton(
//                           onPressed: () {
//                             Get.to(HomeUserScreen());
//                           },
//                           icon: Icon(Icons.arrow_back_ios)),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           TextUtiles(
//                             title: hall.name.toString(),
//                             fontWeight: FontWeight.w500,
//                             fontSize: 15,
//                           ),
//                           Rating_ViewOneHall_Container()
//                         ],
//                       ),
//                       CircleAvatar(
//                         backgroundImage: hall.hallImage != null
//                             ? NetworkImage(ApiConst.urlImage + hall.hallImage!)
//                             : null,
//                         child: hall.hallImage == null ? Container() : null,
//                       )
//                     ],
//                   ),
//                 ),
//                 Container(
//                   child: Stack(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 4.w, right: 5.w),
//                         child: Container(
//                           height: 135.w,
//                           width: mq.width,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.only(),
//                           ),
//                           child: Stack(
//                             children: [
//                               Container(
//                                 height: 127.w,
//                                 width: mq.width,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.only(
//                                     bottomLeft: Radius.circular(6.w),
//                                     bottomRight: Radius.circular(6.w),
//                                   ),
//                                   color: Colors.white,
//                                   border: Border(
//                                     right: BorderSide(
//                                       width: 0.5,
//                                       color: Colors.grey,
//                                     ),
//                                     left: BorderSide(
//                                       width: 0.5,
//                                       color: Colors.grey,
//                                     ),
//                                     bottom: BorderSide(
//                                       width: 0.6,
//                                       color: Colors.grey,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               ListView(
//                                 children: [
//                                   Container(
//                                     height: 128.w,
//                                     width: mq.width,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.only(
//                                         bottomLeft: Radius.circular(6.w),
//                                         bottomRight: Radius.circular(6.w),
//                                       ),
//                                       color: Colors.white,
//                                       border: Border(
//                                         right: BorderSide(
//                                           width: 0.5,
//                                           color: Colors.grey,
//                                         ),
//                                         left: BorderSide(
//                                           width: 0.5,
//                                           color: Colors.grey,
//                                         ),
//                                         bottom: BorderSide(
//                                           width: 0.6,
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                     ),
//                                     child: Column(
//                                       children: [
//                                         SizedBox(height: 1.w),
//                                         Padding(
//                                           padding: EdgeInsets.only(
//                                               right: 2.w, left: 2.w),
//                                           child: Row(
//                                             mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                             children: [
//                                               Container(
//                                                 height: 40.w,
//                                                 width: mq.width * 0.85,
//                                                 decoration: BoxDecoration(
//                                                   color: AppColors.white,
//                                                 ),
//                                                 child: hall.hallImage != null
//                                                     ? GestureDetector(
//                                                   onTap: () {
//                                                     Navigator.of(context)
//                                                         .push(
//                                                       MaterialPageRoute(
//                                                         builder: (_) =>
//                                                             Scaffold(
//                                                               appBar: AppBar(
//                                                                   backgroundColor:
//                                                                   Colors
//                                                                       .black),
//                                                               body: PhotoView(
//                                                                 imageProvider:
//                                                                 NetworkImage(
//                                                                   ApiConst.urlImage +
//                                                                       '${hall.hallImage}',
//                                                                 ),
//                                                                 minScale: PhotoViewComputedScale
//                                                                     .contained,
//                                                                 maxScale:
//                                                                 PhotoViewComputedScale
//                                                                     .covered *
//                                                                     3,
//                                                                 initialScale:
//                                                                 PhotoViewComputedScale
//                                                                     .contained,
//                                                               ),
//                                                             ),
//                                                       ),
//                                                     );
//                                                   },
//                                                   child: Image.network(
//                                                     ApiConst.urlImage +
//                                                         '${hall.hallImage}',
//                                                     fit: BoxFit.cover,
//                                                   ),
//                                                 )
//                                                     : Container(
//                                                   height: 40.w,
//                                                   width: mq.width * 0.85,
//                                                   decoration:
//                                                   BoxDecoration(
//                                                     color:
//                                                     AppColors.white,
//                                                   ),
//                                                   child: Container(
//                                                       child: Text('')),
//                                                 ),
//                                               )
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(height: 3.w),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(Icons.house_siding_rounded,
//                                                   size: 21),
//                                               SizedBox(width: 3.w),
//                                               TextUtiles(
//                                                 title: hall.type == 'both'
//                                                     ? "A hall for both Joys and Sorrows."
//                                                     : "A hall for ${hall.type}",
//                                                 fontSize: 13.2,
//                                                 fontWeight: FontWeight.w700,
//                                                 colorTextStyle: Colors.black87
//                                                     .withAlpha(170),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(height: 2.5.w),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(Icons.place_outlined,
//                                                   size: 22),
//                                               SizedBox(width: 3.w),
//                                               TextUtiles(
//                                                 title:
//                                                 hall.location.toString(),
//                                                 fontSize: 13,
//                                                 fontWeight: FontWeight.w700,
//                                                 colorTextStyle: Colors.black87
//                                                     .withAlpha(170),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(height: 2.5.w),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(Icons.people_alt_rounded,
//                                                   size: 21),
//                                               SizedBox(width: 3.w),
//                                               TextUtiles(
//                                                 title:
//                                                 "${hall.capacity} person",
//                                                 fontSize: 12.5,
//                                                 colorTextStyle: Colors.black87
//                                                     .withAlpha(170),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(height: 2.5.w),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(Icons.phone_outlined,
//                                                   size: 21),
//                                               SizedBox(width: 3.w),
//                                               TextUtiles(
//                                                 title:
//                                                 hall.contact.toString(),
//                                                 fontSize: 12.5,
//                                                 colorTextStyle: Colors.black87
//                                                     .withAlpha(170),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(height: 2.5.w),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(Icons.access_time, size: 21),
//                                               SizedBox(width: 3.w),
//                                               TextUtiles(
//                                                 title: "open now",
//                                                 fontSize: 12.5,
//                                                 colorTextStyle: Colors.green
//                                                     .withAlpha(170),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(height: 4.w),
//                                         Padding(
//                                           padding: EdgeInsets.only(
//                                               left: 4.w, right: 5.w),
//                                           child: Row(
//                                             mainAxisAlignment:
//                                             MainAxisAlignment
//                                                 .spaceBetween,
//                                             children: [
//                                               Stack(
//                                                 children: [
//                                                   Container(
//                                                     height: 27.w,
//                                                     width: 32.w,
//                                                     child: Padding(
//                                                       padding: EdgeInsets.only(
//                                                           left: 9.w, top: 1.w),
//                                                       child: TextUtiles(
//                                                           title: "price",
//                                                           fontWeight:
//                                                           FontWeight.w500,
//                                                           fontSize: 13.8),
//                                                     ),
//                                                     decoration: BoxDecoration(
//                                                       color:
//                                                       Colors.grey.shade300,
//                                                       borderRadius:
//                                                       BorderRadius.circular(
//                                                           2.w),
//                                                     ),
//                                                   ),
//                                                   Positioned(
//                                                     bottom: 0,
//                                                     child: Container(
//                                                       height: 20.w,
//                                                       width: 32.w,
//                                                       child: Padding(
//                                                         padding:
//                                                         EdgeInsets.only(
//                                                             left: 2.5.w,
//                                                             top: 1.6.w),
//                                                         child: Obx(() {
//                                                           if (controller
//                                                               .isLoading
//                                                               .value) {
//                                                             return const Center(
//                                                                 child:
//                                                                 CircularProgressIndicator());
//                                                           }
//
//                                                           List<Widget>
//                                                           buildRows(
//                                                               List<Price>
//                                                               prices,
//                                                               String
//                                                               suffix) {
//                                                             return
//                                                             prices.map(
//                                                                     (price) {
//                                                                   return Row(
//                                                                     children: [
//                                                                       TextUtiles(
//                                                                           title:
//                                                                           "${price.guestCount} $suffix:",
//                                                                           fontWeight:
//                                                                           FontWeight
//                                                                               .w400,
//                                                                           fontSize:
//                                                                           12),
//                                                                       SizedBox(
//                                                                           width:
//                                                                           2.w),
//                                                                       TextUtiles(
//                                                                           title:
//                                                                           "${price.price} \$",
//                                                                           fontWeight:
//                                                                           FontWeight
//                                                                               .w600,
//                                                                           fontSize:
//                                                                           12),
//                                                                     ],
//                                                                   );
//                                                                 }).toList();
//                                                           }
//
//                                                           List<Widget>
//                                                           getColumns() {
//                                                             List<Widget>
//                                                             widgets = [];
//
//                                                             if (hall.type ==
//                                                                 "sorrows" ||
//                                                                 hall.type ==
//                                                                     "both") {
//                                                               widgets.addAll(
//                                                                   buildRows(
//                                                                       hallPriceController
//                                                                           .hourPrices,
//                                                                       "hours"));
//                                                             }
//
//                                                             if (hall.type ==
//                                                                 "joys" ||
//                                                                 hall.type ==
//                                                                     "both") {
//                                                               widgets.addAll(
//                                                                   buildRows(
//                                                                       hallPriceController
//                                                                           .cardPrices,
//                                                                       "card"));
//                                                             }
//
//                                                             return widgets;
//                                                           }
//
//                                                           return ListView(
//                                                             children: [
//                                                               Column(
//                                                                 mainAxisAlignment:
//                                                                 MainAxisAlignment
//                                                                     .spaceBetween,
//                                                                 children: [
//                                                                   ...getColumns(),
//                                                                   SizedBox(
//                                                                       height:
//                                                                       1.w),
//                                                                 ],
//                                                               ),
//                                                             ],
//                                                           );
//                                                         }),
//                                                       ),
//                                                       decoration: BoxDecoration(
//                                                         color: Colors.white,
//                                                         borderRadius:
//                                                         BorderRadius
//                                                             .circular(2.w),
//                                                         border: Border(
//                                                           right: BorderSide(
//                                                               width: 0.5,
//                                                               color:
//                                                               Colors.grey),
//                                                           left: BorderSide(
//                                                               width: 0.5,
//                                                               color:
//                                                               Colors.grey),
//                                                           bottom: BorderSide(
//                                                               width: 0.5,
//                                                               color:
//                                                               Colors.grey),
//                                                           top: BorderSide(
//                                                               width: 0.5,
//                                                               color:
//                                                               Colors.grey),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   )
//                                                 ],
//                                               ),
//                                               Stack(
//                                                 children: [
//                                                   Container(
//                                                     height: 27.w,
//                                                     width: 45.w,
//                                                     decoration: BoxDecoration(
//                                                       color:
//                                                       Colors.grey.shade300,
//                                                       borderRadius:
//                                                       BorderRadius.circular(
//                                                           2.w),
//                                                     ),
//                                                     child: Padding(
//                                                       padding: EdgeInsets.only(
//                                                           left: 9.w, top: 1.w),
//                                                       child: TextUtiles(
//                                                         title:
//                                                         "Available events",
//                                                         fontWeight:
//                                                         FontWeight.w500,
//                                                         fontSize: 13.8,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   Positioned(
//                                                     bottom: 0,
//                                                     child: Container(
//                                                       height: 20.w,
//                                                       width: 45.w,
//                                                       decoration: BoxDecoration(
//                                                         color: Colors.white,
//                                                         borderRadius:
//                                                         BorderRadius
//                                                             .circular(2.w),
//                                                         border: Border.all(
//                                                             color: Colors.grey,
//                                                             width: 0.5),
//                                                       ),
//                                                       child: Padding(
//                                                         padding:
//                                                         EdgeInsets.only(
//                                                             left: 3.5.w,
//                                                             top: 1.6.w),
//                                                         child: Obx(() {
//                                                           final events = controller
//                                                               .hallDetails
//                                                               .value
//                                                               .events;
//                                                           if (events ==
//                                                               null ||
//                                                               events.isEmpty) {
//                                                             return Center(
//                                                               child: TextUtiles(
//                                                                 title:
//                                                                 "No events",
//                                                                 fontWeight:
//                                                                 FontWeight
//                                                                     .w400,
//                                                                 fontSize: 12,
//                                                               ),
//                                                             );
//                                                           }
//
//                                                           return Column(
//                                                             mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .start,
//                                                             children: events
//                                                                 .map((event) {
//                                                               return Row(
//                                                                 children: [
//                                                                   TextUtiles(
//                                                                     title: ".",
//                                                                     fontWeight:
//                                                                     FontWeight
//                                                                         .w900,
//                                                                     fontSize:
//                                                                     13,
//                                                                   ),
//                                                                   SizedBox(
//                                                                       width:
//                                                                       2.w),
//                                                                   TextUtiles(
//                                                                     title:
//                                                                     event,
//                                                                     fontWeight:
//                                                                     FontWeight
//                                                                         .w400,
//                                                                     fontSize:
//                                                                     12,
//                                                                   ),
//                                                                 ],
//                                                               );
//                                                             }).toList(),
//                                                           );
//                                                         }),
//                                                       ),
//                                                     ),
//                                                   )
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(height: 3.7.w),
//                                         Padding(
//                                           padding: EdgeInsets.only(
//                                               left: 4.2.w, right: 4.2.w),
//                                           child: Row(
//                                             mainAxisAlignment:
//                                             MainAxisAlignment.spaceEvenly,
//                                             children: [
//                                               Expanded(
//                                                 child: ButtonScreen(
//                                                   title: 'Photo',
//                                                   onTap: () {
//                                                     controller
//                                                         .fetchEventImages(
//                                                         homeUserController
//                                                             .hallId_pub);
//                                                     typeHall != null &&
//                                                         (typeHall ==
//                                                             'joys' ||
//                                                             typeHall ==
//                                                                 'sorrows')
//                                                         ? Get.toNamed(
//                                                         PhotoJoysOrReleviedScreen
//                                                             .name)
//                                                         : Get.toNamed(
//                                                         BothRe_JoysHallPhotoScreen
//                                                             .name);
//                                                   },
//                                                   colorTextStyle: Colors.black,
//                                                   colorContainer:
//                                                   Colors.grey.shade300,
//                                                   fontSize: 13.4,
//                                                   height: 8.7.w,
//                                                   borderRadius:
//                                                   BorderRadius.all(
//                                                       Radius.circular(7)),
//                                                   fontWeight: FontWeight.w500,
//                                                 ),
//                                               ),
//                                               SizedBox(width: 2.4.w),
//                                               Expanded(
//                                                 child: ButtonScreen(
//                                                   title: 'Video',
//                                                   onTap: () {
//                                                     controller
//                                                         .fetchEventVideos(
//                                                         homeUserController
//                                                             .hallId_pub);
//                                                     typeHall != null &&
//                                                         (typeHall ==
//                                                             'joys' ||
//                                                             typeHall ==
//                                                                 'sorrows')
//                                                         ? Get.toNamed(
//                                                         VedioJoysOrReleviedScreen
//                                                             .name)
//                                                         : Get.toNamed(
//                                                         BothRe_JoysHallVideoScreen
//                                                             .name);
//                                                   },
//                                                   colorTextStyle: Colors.black,
//                                                   colorContainer:
//                                                   Colors.grey.shade300,
//                                                   fontSize: 13.4,
//                                                   height: 9.8.w,
//                                                   borderRadius:
//                                                   BorderRadius.all(
//                                                       Radius.circular(7)),
//                                                   fontWeight: FontWeight.w500,
//                                                 ),
//                                               ),
//                                               SizedBox(width: 2.4.w),
//                                               Expanded(
//                                                 child: ButtonScreen(
//                                                   title: 'Service',
//                                                   onTap: () {
//                                                     typeHall != null &&
//                                                         typeHall == 'joys'
//                                                         ? Get.toNamed(
//                                                         JoysHallServicesScreen
//                                                             .name)
//                                                         : typeHall != null &&
//                                                         typeHall ==
//                                                             'both'
//                                                         ? Get.toNamed(
//                                                         BothRe_JoysHallServicesScreen
//                                                             .name)
//                                                         : Get.toNamed(
//                                                         RelievedHallServicesScreen
//                                                             .name);
//                                                   },
//                                                   colorTextStyle: Colors.black,
//                                                   colorContainer:
//                                                   Colors.grey.shade300,
//                                                   fontSize: 13.4,
//                                                   height: 9.8.w,
//                                                   borderRadius:
//                                                   BorderRadius.all(
//                                                       Radius.circular(7)),
//                                                   fontWeight: FontWeight.w500,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(height: 3.5.w),
//                                       ],
//                                     ),
//                                   ),
//                                   SizedBox(height: 3.7.w),
//                                   Padding(
//                                     padding: EdgeInsets.only(
//                                         left: 4.2.w,
//                                         right: 4.2.w,
//                                         bottom: 0.5.w),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                       MainAxisAlignment.spaceEvenly,
//                                       children: [
//                                         Expanded(
//                                           child: ButtonScreen(
//                                             title: 'Booking a viewing',
//                                             onTap: () {
//                                               Get.toNamed(ChatUserScreen.name);
//                                             },
//                                             colorTextStyle: Colors.white,
//                                             colorContainer:
//                                             AppColors.zayteGamiq,
//                                             fontSize: 14.5,
//                                             height: 10.w,
//                                             borderRadius: BorderRadius.all(
//                                                 Radius.circular(7)),
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                         SizedBox(width: 2.4.w),
//                                         Expanded(
//                                           child: ButtonScreen(
//                                             title: 'Booking now',
//                                             onTap: () {
//                                               Get.toNamed(
//                                                   BookingUserScreen.name);
//                                             },
//                                             colorTextStyle: Colors.white,
//                                             colorContainer:
//                                             AppColors.zayteGamiq,
//                                             fontSize: 14.5,
//                                             height: 10.w,
//                                             borderRadius: BorderRadius.all(
//                                                 Radius.circular(7)),
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//                 Padding(
//                   padding: EdgeInsets.only(
//                       left: 5.w, right: 5.w, bottom: 2.w, top: 3.2.w),
//                   child: UserNavigBarHallDetails(),
//                 ),
//               ],
//             ),
//           );
//         }
//       }),
//     );
//   }
// }
//




// class BothDetailsJoysReHallScreen
//     extends GetView<BothDetailsJoysReHallController> {
//   // const WaitHallAdminScreen({Key? key}) : super(key: key);
//
//   static const name = '/BothDetailsJoysReHallScreen';
//   static final page = GetPage(
//       name: name,
//       page: () => BothDetailsJoysReHallScreen(),
//       binding: BothDetailsJoysReHallBinding());
//
// // متغير يحمل الصورة المعالجة بعد التصفية
//   final Rx<Uint8List?> filteredImageBytes = Rx<Uint8List?>(null);
//
//   @override
//   Widget build(BuildContext context) {
//     var mq = MediaQuery.of(context).size;
//     HomeUserController homeUserController = Get.put(HomeUserController());
//
//     final HallPriceController hallPriceController = Get.put(HallPriceController());
//
//
//     return AppScaffold(
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: CircularProgressIndicator());
//         } else if (controller.errorMessage.isNotEmpty) {
//           return Center(child: Text(controller.errorMessage.value));
//         } else {
//           ViewDetailsOneHallModel hall = controller.hallDetails.value;
//
//           hallPriceController.loadHallPrices(hall.id!.toInt(),'${ hall.type.toString()}');
//
//           var typeHall = controller.hallDetails.value.type;
//           return Container(
//             //color: Colors.grey.shade300,
//             child: Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(
//                       left: 3.5.w, top: 3.4.w, right: 4.w, bottom: 1.w),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       IconButton(
//                           onPressed: () {
//                             Get.to(HomeUserScreen());
//                           },
//                           icon: Icon(Icons.arrow_back_ios)),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           TextUtiles(
//                             title: hall.name.toString(),
//                             //"Al-Shame Place Hall",
//                             fontWeight: FontWeight.w500,
//                             fontSize: 15,
//                           ),
//                           Rating_ViewOneHall_Container()
//                         ],
//                       ),
//                       CircleAvatar(
//                         backgroundImage: hall.hallImage != null
//                             ? NetworkImage(ApiConst.urlImage + hall.hallImage!)
//                             : null,
//                         child: hall.hallImage == null ? Container() : null,
//                       )
//                     ],
//                   ),
//                 ),
//                 Container(
//                   child: Stack(
//                     children: [
//                       // SizedBox(height: 1.w,),
//                       Padding(
//                         padding: EdgeInsets.only(left: 4.w, right: 5.w),
//                         child: Container(
//                           height: 135.w,
//                           width: mq.width,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.only(
//                                 // bottomLeft: Radius.circular(6.w),
//                                 // bottomRight: Radius.circular(6.w),
//
//                                 ),
//                           ),
//                           child: Stack(
//                             children: [
//                               Container(
//                                 height: 127.w,
//                                 width: mq.width,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.only(
//                                     bottomLeft: Radius.circular(6.w),
//                                     bottomRight: Radius.circular(6.w),
//                                   ),
//                                   color: Colors.white,
//                                   border: Border(
//                                     right: BorderSide(
//                                       width: 0.5,
//                                       color: Colors.grey,
//                                     ),
//                                     left: BorderSide(
//                                       width: 0.5,
//                                       color: Colors.grey,
//                                     ),
//                                     bottom: BorderSide(
//                                       width: 0.6,
//                                       color: Colors.grey,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               ListView(
//                                 children: [
//                                   Container(
//                                     height: 128.w,
//                                     width: mq.width,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.only(
//                                         bottomLeft: Radius.circular(6.w),
//                                         bottomRight: Radius.circular(6.w),
//                                       ),
//                                       color: Colors.white,
//                                       border: Border(
//                                         right: BorderSide(
//                                           width: 0.5,
//                                           color: Colors.grey,
//                                         ),
//                                         left: BorderSide(
//                                           width: 0.5,
//                                           color: Colors.grey,
//                                         ),
//                                         bottom: BorderSide(
//                                           width: 0.6,
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                     ),
//                                     child: Column(
//                                       children: [
//                                         SizedBox(
//                                           height: 1.w,
//                                         ),
//                                         Padding(
//                                           padding: EdgeInsets.only(right: 2.w, left: 2.w),
//                                           child: Row(
//                                             mainAxisAlignment: MainAxisAlignment.start,
//                                             children: [
//                                               Container(
//                                                 height: 40.w,
//                                                 width: mq.width * 0.85,
//                                                 decoration: BoxDecoration(
//                                                   color: AppColors.white,
//                                                 ),
//                                                 child: hall.hallImage != null
//                                                     ? GestureDetector(
//                                                   onTap: () {
//                                                     Navigator.of(context).push(
//                                                       MaterialPageRoute(
//                                                         builder: (_) => Scaffold(
//                                                          appBar: AppBar(backgroundColor: Colors.black),
//                                                           body: PhotoView(
//                                                             imageProvider: NetworkImage(
//                                                               ApiConst.urlImage +'${hall.hallImage}',
//                                                             ),
//                                                             minScale: PhotoViewComputedScale.contained,
//                                                             maxScale: PhotoViewComputedScale.covered * 3,
//                                                             initialScale: PhotoViewComputedScale.contained,
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     );
//                                                   },
//                                                   child:
//                                                   Image.network(
//                                                     ApiConst.urlImage + '${hall.hallImage}',
//                                                     fit: BoxFit.cover,
//                                                   ),
//                                                 )
//                                                     : Container(
//                                                   height: 40.w,
//                                                   width: mq.width * 0.85,
//                                                   decoration: BoxDecoration(
//                                                     color: AppColors.white,
//                                                   ),
//                                                   child: Container(child: Text('')),
//                                                 ),
//                                               )
//                                             ],
//                                           ),
//                                         ),
//
//                                         SizedBox(
//                                           height: 3.w,
//                                         ),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(
//                                                 Icons.house_siding_rounded,
//                                                 size: 21,
//                                               ),
//                                               SizedBox(
//                                                 width: 3.w,
//                                               ),
//                                               TextUtiles(
//                                                   title:
//                                                   hall.type == 'both'
//                                                       ? "A hall for both Joys and Sorrows."
//                                                       :
//                                                   "A hall for ${hall.type}",
//                                                   fontSize: 13.2,
//                                                   fontWeight: FontWeight.w700,
//                                                   colorTextStyle: Colors.black87
//                                                       .withAlpha(170)),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           height: 2.5.w,
//                                         ),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(
//                                                 Icons.place_outlined,
//                                                 size: 22,
//                                               ),
//                                               SizedBox(
//                                                 width: 3.w,
//                                               ),
//                                               TextUtiles(
//                                                   title:
//                                                       hall.location.toString(),
//                                                   //"Syria, Damascus, Mezzeh",
//                                                   fontSize: 13,
//                                                   fontWeight: FontWeight.w700,
//                                                   colorTextStyle: Colors.black87
//                                                       .withAlpha(170)),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           height: 2.5.w,
//                                         ),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(
//                                                 Icons.people_alt_rounded,
//                                                 size: 21,
//                                               ),
//                                               SizedBox(
//                                                 width: 3.w,
//                                               ),
//                                               TextUtiles(
//                                                   title:
//                                                       "${hall.capacity} person",
//                                                   //"300 person",
//                                                   fontSize: 12.5,
//                                                   colorTextStyle: Colors.black87
//                                                       .withAlpha(170)),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           height: 2.5.w,
//                                         ),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(
//                                                 Icons.phone_outlined,
//                                                 size: 21,
//                                               ),
//                                               SizedBox(
//                                                 width: 3.w,
//                                               ),
//                                               TextUtiles(
//                                                   title:
//                                                       hall.contact.toString(),
//                                                   // "0987654321",
//                                                   fontSize: 12.5,
//                                                   colorTextStyle: Colors.black87
//                                                       .withAlpha(170)),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           height: 2.5.w,
//                                         ),
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 4.w),
//                                           child: Row(
//                                             children: [
//                                               Icon(
//                                                 Icons.access_time,
//                                                 size: 21,
//                                               ),
//                                               SizedBox(
//                                                 width: 3.w,
//                                               ),
//                                               TextUtiles(
//                                                   title: "open now",
//                                                   fontSize: 12.5,
//                                                   colorTextStyle: Colors.green
//                                                       .withAlpha(170)),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           height: 4.w,
//                                         ),
//                                         Padding(
//                                           padding: EdgeInsets.only(
//                                               left: 4.w, right: 5.w),
//                                           child: Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Stack(
//                                                 children: [
//                                                   Container(
//                                                     height: 27.w,
//                                                     width: 32.w,
//                                                     child: Padding(
//                                                       padding: EdgeInsets.only(
//                                                           left: 9.w, top: 1.w),
//                                                       child: TextUtiles(
//                                                           title: "price",
//                                                           fontWeight:
//                                                               FontWeight.w500,
//                                                           fontSize: 13.8),
//                                                     ),
//                                                     decoration: BoxDecoration(
//                                                       color:
//                                                           Colors.grey.shade300,
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               2.w),
//                                                     ),
//                                                   ),
//                                                   Positioned(
//                                                     bottom: 0,
//                                                     child: Container(
//                                                       height: 20.w,
//                                                       width: 32.w,
//                                                       child: Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 left: 2.5.w,
//                                                                 top: 1.6.w),
//                                                         child:
//                                                         // في ملف الواجهة UI
//
//                                                         Obx(() {
//                                                           if (controller.isLoading.value) {
//                                                             return const Center(child: CircularProgressIndicator());
//                                                           }
//
//                                                           List<Widget> buildRows(List<Price> prices, String suffix) {
//                                                             return prices.map((price) {
//                                                               return Row(
//                                                                 children: [
//                                                                   TextUtiles(
//                                                                       title: "${price.guestCount} $suffix:",
//                                                                       fontWeight: FontWeight.w400,
//                                                                       fontSize: 12),
//                                                                   SizedBox(width: 2.w),
//                                                                   TextUtiles(
//                                                                       title: "${price.price} \$",
//                                                                       fontWeight: FontWeight.w600,
//                                                                       fontSize: 12),
//                                                                 ],
//                                                               );
//                                                             }).toList();
//                                                           }
//
//                                                           List<Widget> getColumns() {
//                                                             List<Widget> widgets = [];
//
//                                                             if (hall.type == "sorrows" || hall.type == "both") {
//                                                               widgets.addAll(buildRows(hallPriceController.hourPrices, "hours"));
//                                                             }
//
//                                                             if (hall.type == "joys" || hall.type == "both") {
//                                                               widgets.addAll(buildRows(hallPriceController.cardPrices, "card"));
//                                                             }
//
//                                                             return widgets;
//                                                           }
//
//                                                           return ListView(
//                                                             children: [
//                                                               Column(
//                                                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                                 children: [
//                                                                   ...getColumns(),
//                                                                   SizedBox(height: 1.w),
//                                                                 ],
//                                                               ),
//                                                             ],
//                                                           );
//                                                         }),
//
//                                                         // Column(
//                                                         //   mainAxisAlignment:
//                                                         //       MainAxisAlignment
//                                                         //           .spaceBetween,
//                                                         //   children: [
//                                                         //     Row(
//                                                         //       children: [
//                                                         //         TextUtiles(
//                                                         //             title:
//                                                         //                 "2 hours:",
//                                                         //             fontWeight:
//                                                         //                 FontWeight
//                                                         //                     .w400,
//                                                         //             fontSize:
//                                                         //                 12),
//                                                         //         SizedBox(
//                                                         //           width: 2.w,
//                                                         //         ),
//                                                         //         TextUtiles(
//                                                         //             title:
//                                                         //                 "20 \$",
//                                                         //             fontWeight:
//                                                         //                 FontWeight
//                                                         //                     .w600,
//                                                         //             fontSize:
//                                                         //                 12),
//                                                         //       ],
//                                                         //     ),
//                                                         //     Row(
//                                                         //       children: [
//                                                         //         TextUtiles(
//                                                         //             title:
//                                                         //                 "3 hours:",
//                                                         //             fontWeight:
//                                                         //                 FontWeight
//                                                         //                     .w400,
//                                                         //             fontSize:
//                                                         //                 12),
//                                                         //         SizedBox(
//                                                         //           width: 2.w,
//                                                         //         ),
//                                                         //         TextUtiles(
//                                                         //             title:
//                                                         //                 "30 \$",
//                                                         //             fontWeight:
//                                                         //                 FontWeight
//                                                         //                     .w600,
//                                                         //             fontSize:
//                                                         //                 12),
//                                                         //       ],
//                                                         //     ),
//                                                         //     Row(
//                                                         //       children: [
//                                                         //         TextUtiles(
//                                                         //             title:
//                                                         //                 "4 hours:",
//                                                         //             fontWeight:
//                                                         //                 FontWeight
//                                                         //                     .w400,
//                                                         //             fontSize:
//                                                         //                 12),
//                                                         //         SizedBox(
//                                                         //           width: 2.w,
//                                                         //         ),
//                                                         //         TextUtiles(
//                                                         //             title:
//                                                         //                 "40 \$",
//                                                         //             fontWeight:
//                                                         //                 FontWeight
//                                                         //                     .w600,
//                                                         //             fontSize:
//                                                         //                 12),
//                                                         //       ],
//                                                         //     ),
//                                                         //     SizedBox(
//                                                         //       height: 1.w,
//                                                         //     ),
//                                                         //   ],
//                                                         // ),
//                                                       ),
//                                                       decoration: BoxDecoration(
//                                                         color: Colors.white,
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(2.w),
//                                                         border: Border(
//                                                           right: BorderSide(
//                                                             width: 0.5,
//                                                             color: Colors.grey,
//                                                           ),
//                                                           left: BorderSide(
//                                                             width: 0.5,
//                                                             color: Colors.grey,
//                                                           ),
//                                                           bottom: BorderSide(
//                                                             width: 0.5,
//                                                             color: Colors.grey,
//                                                           ),
//                                                           top: BorderSide(
//                                                             width: 0.5,
//                                                             color: Colors.grey,
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   )
//                                                 ],
//                                               ),
//                                               Stack(
//                                                 children: [
//                                                   Container(
//                                                     height: 27.w,
//                                                     width: 45.w,
//                                                     decoration: BoxDecoration(
//                                                       color:
//                                                           Colors.grey.shade300,
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               2.w),
//                                                     ),
//                                                     child: Padding(
//                                                       padding: EdgeInsets.only(
//                                                           left: 9.w, top: 1.w),
//                                                       child: TextUtiles(
//                                                         title:
//                                                             "Available events",
//                                                         fontWeight:
//                                                             FontWeight.w500,
//                                                         fontSize: 13.8,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   Positioned(
//                                                     bottom: 0,
//                                                     child: Container(
//                                                       height: 20.w,
//                                                       width: 45.w,
//                                                       decoration: BoxDecoration(
//                                                         color: Colors.white,
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(2.w),
//                                                         border: Border.all(
//                                                             color: Colors.grey,
//                                                             width: 0.5),
//                                                       ),
//                                                       child: Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 left: 3.5.w,
//                                                                 top: 1.6.w),
//                                                         child: Obx(() {
//                                                           final events =
//                                                               controller
//                                                                   .hallDetails
//                                                                   .value
//                                                                   .events;
//                                                           if (events == null ||
//                                                               events.isEmpty) {
//                                                             return Center(
//                                                               child: TextUtiles(
//                                                                 title:
//                                                                     "No events",
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w400,
//                                                                 fontSize: 12,
//                                                               ),
//                                                             );
//                                                           }
//
//                                                           return Column(
//                                                             mainAxisAlignment:
//                                                                 MainAxisAlignment
//                                                                     .start,
//                                                             children: events
//                                                                 .map((event) {
//                                                               return Row(
//                                                                 children: [
//                                                                   TextUtiles(
//                                                                     title: ".",
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .w900,
//                                                                     fontSize:
//                                                                         13,
//                                                                   ),
//                                                                   SizedBox(
//                                                                       width:
//                                                                           2.w),
//                                                                   TextUtiles(
//                                                                     title:
//                                                                         event,
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .w400,
//                                                                     fontSize:
//                                                                         12,
//                                                                   ),
//                                                                 ],
//                                                               );
//                                                             }).toList(),
//                                                           );
//                                                         }),
//                                                       ),
//                                                     ),
//                                                   )
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           height: 3.7.w,
//                                         ),
//                                         Padding(
//                                           padding: EdgeInsets.only(
//                                               left: 4.2.w, right: 4.2.w),
//                                           child: Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceEvenly,
//                                             children: [
//                                               Expanded(
//                                                 child: ButtonScreen(
//                                                   title: 'Photo',
//                                                   onTap: () {
//                                                     controller.fetchEventImages(
//                                                         homeUserController
//                                                             .hallId_pub);
//                                                     print(
//                                                         '...typeHall.........\n');
//                                                     print(typeHall);
//                                                     //typeHall --->  'joys', 'sorrows', 'both'
//                                                     typeHall != null &&
//                                                             (typeHall ==
//                                                                     'joys' ||
//                                                                 typeHall ==
//                                                                     'sorrows')
//                                                         ? Get.toNamed(
//                                                             PhotoJoysOrReleviedScreen
//                                                                 .name)
//                                                         : Get.toNamed(
//                                                             BothRe_JoysHallPhotoScreen
//                                                                 .name);
//                                                   },
//                                                   colorTextStyle: Colors.black,
//                                                   colorContainer:
//                                                       Colors.grey.shade300,
//                                                   fontSize: 13.4,
//                                                   height: 8.7.w,
//                                                   borderRadius:
//                                                       BorderRadius.all(
//                                                           Radius.circular(7)),
//                                                   fontWeight: FontWeight.w500,
//                                                 ),
//                                               ),
//                                               SizedBox(
//                                                 width: 2.4.w,
//                                               ),
//                                               Expanded(
//                                                 child: ButtonScreen(
//                                                   title: 'Video',
//                                                   onTap: () {
//                                                     controller.fetchEventVideos(
//                                                         homeUserController
//                                                             .hallId_pub);
//
//                                                     print(
//                                                         '...typeHall.........\n');
//                                                     print(typeHall);
//                                                     //typeHall --->  'joys', 'sorrows', 'both'
//                                                     typeHall != null &&
//                                                             (typeHall ==
//                                                                     'joys' ||
//                                                                 typeHall ==
//                                                                     'sorrows')
//                                                         ? Get.toNamed(
//                                                             VedioJoysOrReleviedScreen
//                                                                 .name)
//                                                         : Get.toNamed(
//                                                             BothRe_JoysHallVideoScreen
//                                                                 .name);
//                                                   },
//                                                   colorTextStyle: Colors.black,
//                                                   colorContainer:
//                                                       Colors.grey.shade300,
//                                                   fontSize: 13.4,
//                                                   height: 9.8.w,
//                                                   borderRadius:
//                                                       BorderRadius.all(
//                                                           Radius.circular(7)),
//                                                   fontWeight: FontWeight.w500,
//                                                 ),
//                                               ),
//                                               SizedBox(
//                                                 width: 2.4.w,
//                                               ),
//                                               Expanded(
//                                                 child: ButtonScreen(
//                                                   title: 'Service',
//                                                   onTap: () {
//                                                     print(
//                                                         '...typeHall.........\n');
//                                                     print(typeHall);
//                                                     //typeHall --->  'joys', 'sorrows', 'both'
//                                                     typeHall != null &&
//                                                             typeHall == 'joys'
//                                                         ? Get.toNamed(
//                                                             JoysHallServicesScreen
//                                                                 .name)
//                                                         : typeHall != null &&
//                                                                 typeHall ==
//                                                                     'both'
//                                                             ? Get.toNamed(
//                                                                 BothRe_JoysHallServicesScreen
//                                                                     .name)
//                                                             : Get.toNamed(
//                                                                 RelievedHallServicesScreen
//                                                                     .name);
//                                                   },
//                                                   colorTextStyle: Colors.black,
//                                                   colorContainer:
//                                                       Colors.grey.shade300,
//                                                   fontSize: 13.4,
//                                                   height: 9.8.w,
//                                                   borderRadius:
//                                                       BorderRadius.all(
//                                                           Radius.circular(7)),
//                                                   fontWeight: FontWeight.w500,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           height: 3.5.w,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     height: 3.7.w,
//                                   ),
//                                   Padding(
//                                     padding: EdgeInsets.only(
//                                         left: 4.2.w,
//                                         right: 4.2.w,
//                                         bottom: 0.5.w),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceEvenly,
//                                       children: [
//                                         Expanded(
//                                           child: ButtonScreen(
//                                             title: 'Booking a viewing',
//                                             onTap: () {
//                                               Get.toNamed(ChatUserScreen.name);
//                                             },
//                                             colorTextStyle: Colors.white,
//                                             colorContainer:
//                                                 AppColors.zayteGamiq,
//                                             fontSize: 14.5,
//                                             height: 10.w,
//                                             borderRadius: BorderRadius.all(
//                                                 Radius.circular(7)),
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                         SizedBox(
//                                           width: 2.4.w,
//                                         ),
//                                         Expanded(
//                                           child: ButtonScreen(
//                                             title: 'Booking now',
//                                             onTap: () {
//                                               Get.toNamed(
//                                                   BookingUserScreen.name);
//                                             },
//                                             colorTextStyle: Colors.white,
//                                             colorContainer:
//                                                 AppColors.zayteGamiq,
//                                             fontSize: 14.5,
//                                             height: 10.w,
//                                             borderRadius: BorderRadius.all(
//                                                 Radius.circular(7)),
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//                 Padding(
//                   padding: EdgeInsets.only(
//                       left: 5.w, right: 5.w, bottom: 2.w, top: 3.2.w),
//                   child: UserNavigBarHallDetails(),
//                 ),
//               ],
//             ),
//           );
//         }
//       }),
//     );
//   }
// }
