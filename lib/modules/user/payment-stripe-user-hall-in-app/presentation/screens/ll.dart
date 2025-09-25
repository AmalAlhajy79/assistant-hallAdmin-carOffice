// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:hall_gradition/core/consts/api_const.dart';
// import 'package:uni_links/uni_links.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'dart:async';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// // void main() async {
// //   await GetStorage.init();
// //   runApp(MyAppy());
// // }
// //
// // class MyAppy extends StatefulWidget {
// //   @override
// //   State<MyAppy> createState() => _MyAppState();
// // }
//
// class _MyAppState extends State<MyAppy> {
//   StreamSubscription? _sub;
//   final StripeController stripeController = Get.put(StripeController());
//
//   @override
//   void initState() {
//     super.initState();
//     _initUniLinks();
//   }
//
//   Future<void> _initUniLinks() async {
//     // استماع للروابط عندما يكون التطبيق مفتوح
//     _sub = uriLinkStream.listen((Uri? uri) {
//       if (uri != null) {
//         _handleStripeCallback(uri);
//       }
//     }, onError: (err) {
//       print("خطأ في استماع الروابط: $err");
//     });
//
//     // جلب الرابط إذا تم فتح التطبيق من خلال رابط
//     try {
//       final initialUri = await getInitialUri();
//       if (initialUri != null) {
//         _handleStripeCallback(initialUri);
//       }
//     } catch (e) {
//       print('خطأ في استقبال الرابط: $e');
//     }
//   }
//
//   void _handleStripeCallback(Uri uri) {
//     if (uri.scheme == "hallsapp") {
//       if (uri.host == "stripe-success") {
//         print("✅ الدفع تم بنجاح");
//         Get.to(() => SuccessPage());
//       } else if (uri.host == "stripe-failure") {
//         print("❌ الدفع فشل");
//         Get.to(() => FailurePage());
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     _sub?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text("تطبيق الدفع")),
//         body: Center(
//           child: Obx(() {
//             if (stripeController.isLoading.value) {
//               return CircularProgressIndicator();
//             }
//             return ElevatedButton(
//               onPressed: () async {
//                 await stripeController.getStripeUrlAndRedirect();
//               },
//               child: Text("إنشاء حساب Stripe"),
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }
//
// class StripeController extends GetxController {
//   final url = ''.obs;
//   final isLoading = false.obs;
//
//   late StripeDataSource dataSource;
//   final box = GetStorage();
//
//   @override
//   void onInit() {
//     final token ='3|08NbvfjwlmOFc9cYUPUCwgZtnuGze5w6B4tEDdDdb165e452';// box.read('api_token') ?? '';
//     dataSource = StripeDataSource(baseUrl:ApiConst.baseUrl, token: token);
//     super.onInit();
//   }
//
//   Future<void> getStripeUrlAndRedirect() async {
//     try {
//       isLoading.value = true;
//       final result = await dataSource.fetchStripeOnboardingUrl();
//       url.value = result.url;
//
//       if (url.isNotEmpty) {
//         final uri = Uri.parse(url.value);
//         if (await canLaunchUrl(uri)) {
//           await launchUrl(
//             uri,
//             mode: LaunchMode.externalApplication,
//           );
//         } else {
//           Get.snackbar("خطأ", "تعذر فتح الرابط");
//         }
//       } else {
//         Get.snackbar("خطأ", "لم يتم العثور على رابط صالح");
//       }
//     } catch (e) {
//       print(e.toString());
//       Get.snackbar("خطأ", 'حدث خطأ ما');
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   Future<void> checkVerificationStatus() async {
//     try {
//       isLoading.value = true;
//       final result = await dataSource.verifyStripeAccount();
//
//       if (!result.status) {
//         Get.defaultDialog(
//           title: "تأكيد الحساب",
//           content: Text(result.message),
//           confirm: ElevatedButton(
//             onPressed: () async {
//               Get.back();
//               await getStripeUrlAndRedirect();
//             },
//             child: Text("تأكيد الحساب"),
//           ),
//           cancel: TextButton(
//             onPressed: () {
//               Get.back();
//             },
//             child: Text("تجاهل"),
//           ),
//         );
//       } else {
//         Get.snackbar(
//           "تم التحقق",
//           "الحساب مفعل بالكامل",
//           backgroundColor: Colors.greenAccent,
//           colorText: Colors.black,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         "خطأ",
//         e.toString(),
//         backgroundColor: Colors.redAccent,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }
//
// // DataSource and models (كما عندك)
// class StripeDataSource {
//   final String baseUrl;
//   final String token;
//
//   StripeDataSource({required this.baseUrl, required this.token});
//
//   Future<StripeOnboardingModel> fetchStripeOnboardingUrl() async {
//     final url = Uri.parse('https://74b2faa9e095.ngrok-free.app/api/stripe/onboard');
//
//     final response = await http.get(
//       url,
//       headers: {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       },
//     );
//
//     if (response.statusCode == 200) {
//       final jsonBody = json.decode(response.body);
//       return StripeOnboardingModel.fromJson(jsonBody);
//     } else {
//       throw Exception('فشل في جلب رابط Stripe: ${response.body}');
//     }
//   }
//
//   Future<StripeVerificationModel> verifyStripeAccount() async {
//     final url = Uri.parse('https://74b2faa9e095.ngrok-free.app/api/stripe/verify');
//
//     final response = await http.get(
//       url,
//       headers: {
//         'Authorization': 'Bearer $token',
//         'Content-Type': 'application/json',
//       },
//     );
//
//     if (response.statusCode == 200) {
//       final jsonBody = json.decode(response.body);
//       return StripeVerificationModel.fromJson(jsonBody);
//     } else {
//       throw Exception('فشل التحقق من حساب Stripe: ${response.body}');
//     }
//   }
// }
//
// class StripeOnboardingModel {
//   final String url;
//
//   StripeOnboardingModel({required this.url});
//
//   factory StripeOnboardingModel.fromJson(Map<String, dynamic> json) {
//     return StripeOnboardingModel(
//       url: json['url'] ?? '',
//     );
//   }
// }
//
// class StripeVerificationModel {
//   final bool status;
//   final String message;
//
//   StripeVerificationModel({required this.status, required this.message});
//
//   factory StripeVerificationModel.fromJson(Map<String, dynamic> json) {
//     return StripeVerificationModel(
//       status: json['status'] ?? false,
//       message: json['message'] ?? '',
//     );
//   }
// }
//
// // صفحات النجاح والفشل
// class SuccessPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("نجاح الدفع")),
//       body: Center(child: Text("✅ الدفع تم بنجاح 🎉", style: TextStyle(fontSize: 22))),
//     );
//   }
// }
//
// class FailurePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("فشل الدفع")),
//       body: Center(child: Text("❌ حدث خطأ في الدفع", style: TextStyle(fontSize: 22))),
//     );
//   }
// }
