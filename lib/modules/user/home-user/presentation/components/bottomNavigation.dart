import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/fetch-user-MyBooking/presentation/screens/fetch-userBooking-hall-screen.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/screens/homeScreen-user.dart';
import '../../../../../core/consts/app_colors.dart';
import '../../../user-profile/presentation/screens/vieProfile-Client-screen.dart';
import '../../../view-car-office/presentation/screens/view-car-office-screen.dart';

class UserBottomNavigationBar extends StatelessWidget {
  final NavigationUserController controller =
      Get.put(NavigationUserController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
          height: 15.w,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(3.w),
              topRight: Radius.circular(3.w),
              bottomRight: Radius.circular(3.w),
              bottomLeft: Radius.circular(3.w),
            ),
            border: Border(
                left: BorderSide(width: 1),
                right: BorderSide(width: 1),
                top: BorderSide(width: 1),
                bottom: BorderSide(width: 1)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: controller.selectedIndex.value == 0
                      ? AppColors.zayteGamiq
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(2.w),
                    topRight: Radius.circular(2.w),
                    bottomRight: Radius.circular(2.w),
                    bottomLeft: Radius.circular(2.w),
                  ),
                ),

                //Colors.yellowAccent,
                child: Stack(
                  children: [
                    IconButton(
                      icon: Icon(Icons.home,size: 30,
                          color: controller.selectedIndex.value == 0
                              ? Colors.white
                              : Colors.grey.shade600),
                      onPressed: () {
                        controller.changeIndex(0);
                        Get.toNamed(HomeUserScreen.name);
                      },
                    ),

                    Positioned(
                      top: 9.w,
                      right: 1.w,
                      left: 2.w,
                      child: TextUtiles(
                        title: "Home" ,
                        colorTextStyle: controller.selectedIndex.value == 0 ? AppColors.zayteGamiq:Colors.black87,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  color: controller.selectedIndex.value == 1
                      ? AppColors.zayteGamiq
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(3.w),
                    topRight: Radius.circular(3.w),
                    bottomRight: Radius.circular(3.w),
                    bottomLeft: Radius.circular(3.w),
                  ),
                ),
                //Colors.yellowAccent,
                child: Stack(
                  children: [
                    IconButton(
                      icon: Icon(Icons.book_online,
                          color: controller.selectedIndex.value == 1
                              ? Colors.white
                              : Colors.grey.shade600,size: 24,weight: 14.w),
                      onPressed: () {
                        controller.changeIndex(1);
                        Get.to(UserBookingHallListPage());
                      },
                    ),
                    Positioned(

                     // bottom: 0.1,
                      right: 0.w,
                      // left: 0.1.w,
                      top: 8.8.w,
                      child: TextUtiles(
                        title: "Bookings",
                        colorTextStyle: controller.selectedIndex.value == 1 ? AppColors.zayteGamiq:Colors.black87,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: controller.selectedIndex.value == 2
                      ? AppColors.zayteGamiq
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(3.w),
                    topRight: Radius.circular(3.w),
                    bottomRight: Radius.circular(3.w),
                    bottomLeft: Radius.circular(3.w),
                  ),
                ),
                //Colors.yellowAccent,
                child: Stack(
                  children: [
                    IconButton(
                      icon: Icon(Icons.local_taxi,size: 30,
                          color: controller.selectedIndex.value == 2
                              ? Colors.white
                              : Colors.grey.shade600),
                      onPressed: () {
                        controller.changeIndex(2);
                        Get.to(HomeUserCarOfficeScreen());
                      },
                    ),

                    Positioned(
                      bottom: 0,
                      right: 0.w,
                      left: 4.w,
                      top: 8.9.w,
                      child: TextUtiles(
                        title: "Car",
                        colorTextStyle: controller.selectedIndex.value == 3 ? AppColors.zayteGamiq:Colors.black87,
                        fontSize: 10,
                      ),
                    ),

                  ],
                ),
              ),
            ],
          ),
        ));
  }
}

class NavigationUserController extends GetxController {
  var selectedIndex = 0.obs; // تعيين Home كأيقونة افتراضية

  void changeIndex(int index) {
    selectedIndex.value = index; // تحديث الأيقونة المحددة
  }
}
