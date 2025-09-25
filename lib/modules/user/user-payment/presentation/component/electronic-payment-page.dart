import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/cars-service-hall.dart';
import 'package:hall_gradition/modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/promoVideo-service.dart';
import 'package:hall_gradition/modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/protiction-photography-screen.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/core_components/button.dart';
import '../../../../../core/core_components/textUtiles.dart';
import '../../../payment-stripe-user-hall-in-app/data/data-source/supscribe-hallAdmin-data-source.dart';
import '../../../payment-stripe-user-hall-in-app/presentation/controller/supscribe-hallAdmin-controller.dart';
import '../controller/payment-user-binding.dart';
import '../controller/payment-user-controller.dart';



//نهائي قسم الافراح
class ElectronicPaymentScreen extends GetView<PaymentUserController> {
  static const name = '/ElectronicPaymentScreen';
  static final page = GetPage(
      name: name,
      page: () => ElectronicPaymentScreen(),
      binding: PaymentUserBinding());

  @override
  Widget build(BuildContext context) {
    final PaymentStripeToBookingController controller =
    Get.put(PaymentStripeToBookingController(PaymentStripeUserDataSource()));

    var mq = MediaQuery.of(context).size;
    //   final BothJoysReHallController controller = Get.find();

    return Padding(
      padding: EdgeInsets.only(top: 61.w, right: 1.3.w, left: 1.3.w),
      child: ListView(
        children: [
          Container(
            height: mq.height * 20,
            width: mq.width * 45,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(8.w),
                  topLeft: Radius.circular(8.w),
                ),
                color: AppColors.zayteFateh),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 3.w, right: 3.w),
                  child: Container(
                    height: mq.height * 0.80,
                    width: mq.width * 0.90,
                    // color: Colors.red,
                    child: ListView(
                      children: [
                        // if (controller.isLoading.value)
                        //   CircularProgressIndicator()
                        // else
    // ButtonScreen(
    // title: 'Confirm',
    // onTap: () {
    // showModalBottomSheet(
    // context: context,
    // isScrollControlled: true,
    // backgroundColor: Colors.transparent,
    // builder: (context) {
    // return _AnimatedMessageSheet();
    // },
    // );
                          Padding(
                            padding:  EdgeInsets.only(left: 25.w,right: 25.w,top: 30.w),
                            child: ElevatedButton(
                              onPressed: controller.subscribeAndPay,
                              child: TextUtiles(
                                title: 'Pay now',
                                colorTextStyle: Colors.black87,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                                backgroundColor: AppColors.white,
                               // fixedSize: Size.square(10.w),
                                maximumSize: Size(20.w, 16.w)
                              ),
                            ),
                          ),
                        if (controller.errorMessage.isNotEmpty)
                          Padding(
                            padding:  EdgeInsets.all(16.0),
                            child: Text(
                              controller.errorMessage.value,
                              style: TextStyle(color: Colors.red),
                              textAlign: TextAlign.center,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

