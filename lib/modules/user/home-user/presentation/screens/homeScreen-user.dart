
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/core_components/app_scaffold.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/components/gridview/closerToYou.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/components/gridview/lounges.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/components/gridview/offers.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/screens/search-user-screen.dart';

import '../../../../../core/consts/api_const.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/core_components/button.dart';
import '../../../user-notification/data/user-notification-dataSource.dart';
import '../../../user-notification/presentation/controller/user-notification-controller.dart';
import '../../../user-notification/presentation/screens/user-notification-screen.dart';
import '../../../user-profile/presentation/controller/vieProfile-client/vieProfile-client-Controller.dart';
import '../../../user-profile/presentation/screens/vieProfile-Client-screen.dart';
import '../components/bottomNavigation.dart';
import '../controller/home-user-controller.dart';
import '../controller/home-user-pading.dart';

class HomeUserScreen extends GetView<HomeUserController> {
  HomeUserScreen({Key? key}) : super(key: key);
  static const name = '/HomeUserScreen';
  static final page = GetPage(
      name: name,
      page: () => HomeUserScreen(),
      binding: HomeUserBinding());

  final ViewProfileUserController viewProfileUserController =
  Get.put(ViewProfileUserController());



  // final box = GetStorage();
  // final token= '1|uBzXyNkIwDSKh5HdJXLICHrdHjqjP8bWIXnTQ9Klc561db79';//box.read('role');
  // final NotificationController notifController = Get.put(
  //
  //   NotificationController(
  //     remoteDataSource: NotificationRemoteDataSource(
  //       baseUrl:ApiConst.baseUrl,
  //       token:"1|uBzXyNkIwDSKh5HdJXLICHrdHjqjP8bWIXnTQ9Klc561db79",
  //     ),
  //   ),
  // );
  final box = GetStorage(); // GetStorage instance

  late final String token; // سنخزن فيه القيمة المقروءة
  late final NotificationController notifController;

  @override
  Widget build(BuildContext context) {
    // قراءة التوكن من GetStorage عند بناء الـ widget
    token = box.read('api_token') ?? ''; // افتراضياً فارغ لو لم يكن موجود
    notifController = Get.put(
      NotificationController(
        remoteDataSource: NotificationRemoteDataSource(
          baseUrl: ApiConst.baseUrl,
          token: token, // تمرير التوكن هنا
        ),
      ),
    );

    FirebaseMessaging.onMessage.listen((message) {
      Get.snackbar(message.notification?.title ?? "New Notification",
          message.notification?.body ?? "");
      notifController.fetchAll();
    });

    // Click listener (App in background / terminated)
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      Get.to(() => NotificationsScreen());
    });
    return AppScaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        toolbarHeight: 70,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Row(
              children: [
                Obx(() => InkWell(
                  onTap: () {
                    Get.toNamed(ViewProfileClientScreen.name);
                  },
                  child: CircleAvatar(
                    radius: 24,
                    backgroundImage: viewProfileUserController
                        .userProfile.value?.photo !=
                        null
                        ? NetworkImage(ApiConst.urlImage +
                        viewProfileUserController
                            .userProfile.value!.photo)
                        : null,
                    child: viewProfileUserController
                        .userProfile.value?.photo ==
                        null
                        ? const Icon(Icons.person,
                        size: 26, color: Colors.grey)
                        : null,
                  ),
                )),
                const SizedBox(width: 10),
                Obx(() => TextUtiles(
                  title:
                  viewProfileUserController.userProfile.value?.name !=
                      null
                      ? "Hello ${viewProfileUserController.userProfile.value!.name}"
                      : "Hello..",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                )),
              ],
            ),

            //
            // InkWell(
            //   onTap: () {
            //
            //   },
            //   child:
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.grey.shade300,
                child:
                Obx(() {
                  return Stack(
                    children: [
                      Positioned(
                    right: 2,
                        left: 1,
                        top: 1,
                       // bottom: 1,
                        child: IconButton(
                          icon:  Icon(Icons.notifications, size: 35),
                          onPressed: () async {
                            // await notifController.fetchAll();
                            Get.to(() => NotificationsScreen())?.then((_) {
                              notifController.markAllAsRead();
                            });
                          },
                        ),
                      ),
                      if (notifController.unreadCount.value > 0)
                        Positioned(
                          right: 2.3,
                          top: 0.5,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                            child: Text(
                              "${notifController.unreadCount.value}",
                              style: const TextStyle(color: Colors.white, fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  );
                }),
                //NotificationIcon(),
                // const Icon(
                //   Icons.notifications_none_outlined,
                //   size: 24,
                //   color: Colors.black87,
                // ),
            // ),
            ),
          ],
        ),
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          await controller.fetchHalls();
        },
        child: ListView(
          children: [
            Column(
              children: [
                Padding(
                  padding:
                  EdgeInsets.only(left: 5.w, top: 1.w, bottom: 2.w, right: 1.w),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: (){
                          Get.to(() => SearchScreen());
                        },
                        child: Container(
                          height: 11.2.w,
                          width: 90.w,
                          decoration: BoxDecoration(
                            color: Colors.grey.withAlpha(110),
                            borderRadius: BorderRadius.all(Radius.circular(1.w)),
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 2.w),
                              const Icon(Icons.search, color: Colors.black45),
                              SizedBox(width: 2.w),
                              TextUtiles(
                                title: "Search",
                                colorTextStyle: Colors.black45,
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),


                Padding(
                  padding: EdgeInsets.only(left:5.w, right: 5.w, top: 1.2.w),
                  child: Container(
                    height: 45.w,
                    width: MediaQuery.of(context).size.width * 0.9,
                    color: AppColors.white,
                    child: Obx(() {
                      if (controller.halls.isNotEmpty) {
                        var currentHall =
                        controller.halls[controller.currentIndex.value];
                        String? imageUrl = currentHall.hallImage;

                        if (imageUrl != null && imageUrl.isNotEmpty) {
                          return Image.network(
                            ApiConst.urlImage + imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(color: Colors.white);
                            },
                          );
                        } else {
                          return Container(color: Colors.white);
                        }
                      } else {
                        return Container(color: Colors.white);
                      }
                    }),
                  ),
                ),

                /// العنوان Choice
                Padding(
                  padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 4.w),
                  child: Row(
                    children: [
                      TextUtiles(
                        title: "Choice:",
                        fontSize: 18.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),

                /// الأزرار (Lounges / Closer to you / Offers)
                Padding(
                  padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 2.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Obx(() {
                          return ButtonScreen(
                            title: 'Lounges',
                            onTap: () {
                              controller.showList1();
                            },
                            colorTextStyle: controller.showList1Selected.value
                                ? Colors.white
                                : Colors.black,
                            colorContainer: controller.showList1Selected.value
                                ? AppColors.zayteGamiq
                                : Colors.grey.shade200,
                            fontSize: 13.4,
                            height: 10.5.w,
                            borderRadius:
                            const BorderRadius.all(Radius.circular(7)),
                            fontWeight: FontWeight.w500,
                          );
                        }),
                      ),
                      SizedBox(width: 1.w),
                      Expanded(
                        child: Obx(() {
                          return ButtonScreen(
                            title: 'Closer to you',
                            onTap: () {
                              controller.showList2();
                            },
                            colorTextStyle: controller.showList2Selected.value
                                ? Colors.white
                                : Colors.black,
                            colorContainer: controller.showList2Selected.value
                                ? AppColors.zayteGamiq
                                : Colors.grey.shade200,
                            fontSize: 13.4,
                            height: 10.5.w,
                            borderRadius:
                            const BorderRadius.all(Radius.circular(7)),
                            fontWeight: FontWeight.w500,
                          );
                        }),
                      ),
                      SizedBox(width: 1.w),
                      Expanded(
                        child: Obx(() {
                          return ButtonScreen(
                            title: 'Offers',
                            onTap: () {
                              controller.showList3();
                            },
                            colorTextStyle: controller.showList3Selected.value
                                ? Colors.white
                                : Colors.black,
                            colorContainer: controller.showList3Selected.value
                                ? AppColors.zayteGamiq
                                : Colors.grey.shade200,
                            fontSize: 13.4,
                            height: 10.5.w,
                            borderRadius:
                            const BorderRadius.all(Radius.circular(7)),
                            fontWeight: FontWeight.w500,
                          );
                        }),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 1.w),
                Obx(() {
                  return controller.showList1Selected.value
                      ? Lounges()
                      : controller.showList2Selected.value
                      ? CloserToYou()
                      : Offers();
                }),
              ],
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 4.w, right: 5.w, bottom: 3.w),
        child: UserBottomNavigationBar(),
      ),
    );
  }
}
