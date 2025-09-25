import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/core_components/app_scaffold.dart';
import 'package:hall_gradition/core/core_components/button.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import '../../../My-requests-CarOffice/presentation/screens/My-requests-CarOffice-Screen.dart';
import '../../../send-request-to-booking-Car/presentation/screens/user-request-to-booking-car.dart';
import '../../../view-car-office/presentation/controller/car-office-controller.dart';
import '../component/office-card-details.dart';
import '../controller/car-office-binding.dart';
import '../controller/car-office-controller.dart';

class UserCarOfficeDetailsScreen extends StatelessWidget {
  UserCarOfficeDetailsScreen({Key? key}) : super(key: key);
  static const name = '/UserCarOfficeDetailsScreen';
  static final page = GetPage(
      name: name,
      page: () => UserCarOfficeDetailsScreen(),
      binding: UserCarOfficeDetailsBinding());
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserCarOfficeDetailsController>();
    var mq = MediaQuery.of(context).size;

    return AppScaffold(
      appBar: AppBar(
        backgroundColor: AppColors.zayteFateh,
        title: Obx(() => TextUtiles(
          title: controller.officeDetails.value?.name ?? '',
          fontSize: 20,
          fontWeight: FontWeight.w500,
        )),
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back_ios_new_sharp,
            color: Colors.black,
            size: 26,
          ),
        ),
      ),
      body: Container(
        child: Column(
          children: [

            Padding(
              padding: EdgeInsets.only(left: 7.w, top: 6.w, bottom: 2.w, right: 1.w),
              child: Row(
                children: [
                  Container(
                    height: 18.w,
                    width: 84.w,
                    decoration: BoxDecoration(
                      color: Colors.grey.withAlpha(60),
                      borderRadius: BorderRadius.all(Radius.circular(1.w)),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 2.w),
                        Padding(
                          padding: EdgeInsets.only(left: 2.w),
                          child: Row(
                            children: [
                              SizedBox(width: 2.w),
                              Icon(Icons.phone_outlined, color: Colors.black45),
                              SizedBox(width: 3.w),
                              Obx(() => TextUtiles(
                                title: controller.officeDetails.value?.number?.toString() ?? '',
                                colorTextStyle:AppColors.zayteGamiq,
                                fontSize: 16,
                              )),
                            ],
                          ),
                        ),
                        SizedBox(height: 1.w),
                        Padding(
                          padding: EdgeInsets.only(left: 2.w),
                          child: Row(
                            children: [
                              SizedBox(width: 2.w),
                              Icon(Icons.place_outlined, color: Colors.black54),
                              SizedBox(width: 3.w),
                              Obx(() => TextUtiles(
                                title: controller.officeDetails.value?.location ?? '',
                                colorTextStyle: AppColors.zayteGamiq,
                                fontSize: 16,
                              )),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 3.w),
            Padding(
              padding: EdgeInsets.only(left: 8.w),
              child: Row(
                children: [
                  TextUtiles(title: 'All Cars :', fontSize: 17),
                ],
              ),
            ),
            SizedBox(height: 1.w),
            Expanded(child: OfficeCardDetails()),
            SizedBox(height: 1.w),
            Padding(
              padding: EdgeInsets.only(top: 1.w, right: 2.w),
              child: ButtonScreen(
                title: 'view my requests',
                onTap: () {
                  Get.toNamed(UserMyRequestCarOfficeScreen.name);
                },
                weight: 85.w,
                fontSize: 17,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.zero,
                  color: AppColors.zayteGamiq,
                ),
              ),
            ),
            SizedBox(height: 5.w),
          ],
        ),
      ),
    );
  }

}
