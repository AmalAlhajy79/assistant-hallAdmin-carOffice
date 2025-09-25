import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import '../../../../../../core/core_components/textUtiles.dart';
import '../../../send-request-to-booking-Car/presentation/screens/user-request-to-booking-car.dart';
import '../controller/car-office-controller.dart';
class OfficeCardDetails extends StatelessWidget {
  const OfficeCardDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserCarOfficeDetailsController>();

    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }

      final services = controller.officeDetails.value?.services ?? [];

      return Padding(
        padding: EdgeInsets.only(left: 5.w, right: 7.w, top: 2.5.w),
        child: Container(
          height: 108.w,
          width: 90.w,
          color: Colors.white70,
          child:
          ListView(
            children: [
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  crossAxisSpacing: 1.w,
                  mainAxisSpacing: 3.w,
                  childAspectRatio: 1,
                  mainAxisExtent: 155,
                ),
                itemCount: services.length,
                itemBuilder: (context, index) {
                  final car = services[index];

                  return Padding(
                    padding: EdgeInsets.only(right: 1.w, left: 3.9.w),
                    child: InkWell(
                      onTap: () {
                        controller.Id_Servise=index+1;
                        controller.typeCar=car.typeCar;
                        print('controller.typeCar in OfficeCardDetails from user app is: ${controller.typeCar}');
                        Get.toNamed(BookingCarUserPage.name);
                      },
                      child: Stack(
                        alignment: Alignment.topLeft,
                        children: [
                          Container(
                            height: 70.w,
                            width: 79.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(9)),
                              border: Border.all(
                                color: AppColors.zayteGamiq.withOpacity(0.2),
                                width: 5,
                              ),
                            ),
                            child:
                            ClipRRect(
                              borderRadius: BorderRadius.all(Radius.circular(6)),
                              child: Image.network(
                                ApiConst.urlImage+"image/${car.carImage}",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 2.w,
                            left: 3.5.w,
                            child: Container(
                              height: 10.w,
                              width: 72.6.w,
                              decoration: BoxDecoration(
                                color: Colors.grey.withAlpha(80),
                                borderRadius: BorderRadius.all(Radius.circular(9)),
                              ),
                              padding: EdgeInsets.all(8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextUtiles(
                                    title: car.typeCar,
                                    fontSize: 16,
                                    colorTextStyle: Colors.black87,
                                    fontWeight: FontWeight.w500,
                                  ),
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
            ],
          ),
        ),
      );
    });
  }
}

