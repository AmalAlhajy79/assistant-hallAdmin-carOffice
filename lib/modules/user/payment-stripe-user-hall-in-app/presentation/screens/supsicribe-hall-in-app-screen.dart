import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:hall_gradition/modules/hall-admin/subsicribe-hall-in-app/presentation/screens/success-stripe-screen.dart';
import 'package:uni_links/uni_links.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../create-hallAdmin-account-to-payment/presentation/controller/create-account-to-payment-controller.dart';
import '../../data/data-source/supscribe-hallAdmin-data-source.dart';
import '../controller/supscribe-hallAdmin-controller.dart';
import 'error-stripe-screen.dart';

class SubscribeScreen extends StatefulWidget {
  static const name = '/subscribe-screen';
  static final page = GetPage(
    name: name,
    page: () => SubscribeScreen(),
    //  binding: ViewProfileAdminHallBinding()
  );
  @override
  _SubscribeScreenState createState() => _SubscribeScreenState();
}

class _SubscribeScreenState extends State<SubscribeScreen> {
  final SubscriptionController controller =
  Get.put(SubscriptionController(SubscriptionDataSource()));
  final StripeController controllerr = Get.put(StripeController());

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
              SizedBox(height: 2.w,),
              Obx(() => controller.isLoading.value
                  ? CircularProgressIndicator()
                  :
              ElevatedButton(
                onPressed: () async{
                  // try {
                  //   controllerr.isLoading.value = true;
                  //   final result = await controllerr.dataSource.fetchStripeOnboardingUrl();
                  //   final stripeUrl = result.url;
                  //
                  //   if (stripeUrl.isNotEmpty) {
                  //     // انتقل إلى صفحة WebView
                  //     Get.to(() => StripeWebViewPage(url: stripeUrl));
                  //   } else {
                  //     Get.snackbar("خطأ", "لم يتم العثور على رابط صالح");
                  //   }
                  // } catch (e) {
                  //   Get.snackbar("خطأ", e.toString());
                  // } finally {
                  //   controllerr.isLoading.value = false;
                  // }
                  controllerr.getStripeUrlAndRedirect();
                },
                child: Text("إنشاء حساب Stripe"),
              )),
              InkWell(
                onTap: () async {
                  final uri = Uri.parse('https://dashboard.stripe.com/login');
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } else {
                    Get.snackbar('خطأ', 'تعذر فتح الرابط');
                  }
                },
                child: Text(
          'https://dashboard.stripe.com/login',
                  style: TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              // Text(controllerr.url.value),
              SizedBox(height: 2.w,),
              ElevatedButton(
                onPressed: () {
                  controllerr.checkVerificationStatus();
                },
                child: Text("تأكيد حساب Stripe"),
              )
            ],
          );
        }),
      ),
    );
  }
}

// class SubscribeScreen extends StatelessWidget {
//   static const name = '/subscribe-screen';
//   static final page = GetPage(
//     name: name,
//     page: () => SubscribeScreen(),
//     //  binding: ViewProfileAdminHallBinding()
//   );
//   final SubscriptionController controller =
//       Get.put(SubscriptionController(SubscriptionDataSource()));
//   final StripeController controllerr = Get.put(StripeController());
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: TextUtiles(title: 'App Subscription',colorTextStyle: Colors.white,
//           fontWeight: FontWeight.w400,
//           fontSize: 17.8,
//         ),
//         centerTitle: true,
//         backgroundColor: AppColors.col6,
//         leading: IconButton(onPressed: (){Get.back();},icon: Icon(Icons.arrow_back,color: Colors.white,)),
//       ),
//       body: Center(
//         child: Obx(() {
//           return Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               if (controller.isLoading.value)
//                 CircularProgressIndicator()
//               else
//                 ElevatedButton(
//                   onPressed: controller.subscribeAndPay,
//                   child: TextUtiles(
//                       title: 'Subscribe now',
//                       colorTextStyle: Colors.white,
//                       fontWeight: FontWeight.w500,
//                   fontSize: 16,
//                   ),
//                   style: ElevatedButton.styleFrom(
//                     padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
//                     backgroundColor: AppColors.col6,
//                   ),
//                 ),
//               if (controller.errorMessage.isNotEmpty)
//                 Padding(
//                   padding:  EdgeInsets.all(16.0),
//                   child: Text(
//                     controller.errorMessage.value,
//                     style: TextStyle(color: Colors.red),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               SizedBox(height: 2.w,),
//               Obx(() => controller.isLoading.value
//                   ? CircularProgressIndicator()
//                   :
//               ElevatedButton(
//                 onPressed: () async{
//                   // try {
//                   //   controllerr.isLoading.value = true;
//                   //   final result = await controllerr.dataSource.fetchStripeOnboardingUrl();
//                   //   final stripeUrl = result.url;
//                   //
//                   //   if (stripeUrl.isNotEmpty) {
//                   //     // انتقل إلى صفحة WebView
//                   //     Get.to(() => StripeWebViewPage(url: stripeUrl));
//                   //   } else {
//                   //     Get.snackbar("خطأ", "لم يتم العثور على رابط صالح");
//                   //   }
//                   // } catch (e) {
//                   //   Get.snackbar("خطأ", e.toString());
//                   // } finally {
//                   //   controllerr.isLoading.value = false;
//                   // }
//                   controllerr.getStripeUrlAndRedirect();
//                 },
//                 child: Text("إنشاء حساب Stripe"),
//               )),
//               SizedBox(height: 2.w,),
//               ElevatedButton(
//                 onPressed: () {
//                   controllerr.checkVerificationStatus();
//                 },
//                 child: Text("تأكيد حساب Stripe"),
//               )
//             ],
//           );
//         }),
//       ),
//     );
//   }
// }