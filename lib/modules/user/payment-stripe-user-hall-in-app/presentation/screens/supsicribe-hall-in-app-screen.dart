import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/user/payment-stripe-user-hall-in-app/presentation/screens/success-stripe-screen.dart';
import 'package:uni_links/uni_links.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/data-source/supscribe-hallAdmin-data-source.dart';
import '../controller/supscribe-hallAdmin-controller.dart';
import 'error-stripe-screen.dart';

class PaymentStripeUserScreen extends StatefulWidget {
  static const name = '/PaymentStripeUserScreen';
  static final page = GetPage(
    name: name,
    page: () => PaymentStripeUserScreen(),
    //  binding: ViewProfileAdminHallBinding()
  );
  @override
  _SubscribeScreenState createState() => _SubscribeScreenState();
}

class _SubscribeScreenState extends State<PaymentStripeUserScreen> {
  final PaymentStripeToBookingController controller =
  Get.put(PaymentStripeToBookingController(PaymentStripeUserDataSource()));
  final PaymentStripeToBookingController controllerr = Get.put(PaymentStripeToBookingController(PaymentStripeUserDataSource()));

  @override
  void initState() {
    super.initState();
    handleDeepLinks();
  }

  void handleDeepLinks() async {
    try {
      final initialLink = await getInitialLink();
      if (initialLink != null) {
        navigateBasedOnLink(initialLink);
      }

      linkStream.listen((String? link) {
        if (link != null) {
          navigateBasedOnLink(link);
        }
      });
    } catch (e) {
      print('Failed to handle link: $e');
    }
  }

  void navigateBasedOnLink(String link) {
    if (link == 'hallsapp://stripe-success') {
      Get.to(() => StripeSuccessPage());
    } else if (link == 'hallsapp://stripe-failure') {
      Get.to(() => StripeFailurePage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextUtiles(title: 'App Subscription',colorTextStyle: Colors.white,
          fontWeight: FontWeight.w400,
          fontSize: 17.8,
        ),
        centerTitle: true,
        backgroundColor: AppColors.col6,
        leading: IconButton(onPressed: (){Get.back();},icon: Icon(Icons.arrow_back,color: Colors.white,)),
      ),
      body: Center(
        child: Obx(() {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (controller.isLoading.value)
                CircularProgressIndicator()
              else
                ElevatedButton(
                  onPressed: controller.subscribeAndPay,
                  child: TextUtiles(
                    title: 'Subscribe now',
                    colorTextStyle: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                    backgroundColor: AppColors.col6,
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
          );
        }),
      ),
    );
  }
}
