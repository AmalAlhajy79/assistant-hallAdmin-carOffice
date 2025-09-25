
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'core/consts/app_colors.dart';
import 'modules/user/auth/login-Client/presentation/screens/LoginClient.dart';
import 'modules/user/auth/rejester/rejester-user/presentation/screens/rejester-user-screen.dart';
import 'modules/user/booking/presentation/screens/Booking-UserScreen.dart';
import 'modules/user/both-joys-And-relievedHall/joys-And-relieved-details/presentation/screens/joys-or-relevied-photo-screen.dart';
import 'modules/user/both-joys-And-relievedHall/joys-And-relieved-details/presentation/screens/joys-or-relevied-viedio-screen.dart';
import 'modules/user/both-joys-And-relievedHall/joys-And-relieved-details/presentation/screens/joys-reliev-details-photo.dart';
import 'modules/user/both-joys-And-relievedHall/joys-And-relieved-details/presentation/screens/joys-reliev-details-video.dart';
import 'modules/user/both-joys-And-relievedHall/joys-And-relieved-details/presentation/screens/joys-relieved-details-screen.dart';
import 'modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/cars-service-hall.dart';
import 'modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/decor-joys-service.dart';
import 'modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/hospitality-service.dart';
import 'modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/joys.dart';
import 'modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/promoVideo-service.dart';
import 'modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/protiction-photography-screen.dart';
import 'modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/relieved.dart';
import 'modules/user/both-joys-And-relievedHall/services-hall/services-both-Jo-Re-hall/presentation/screens/services-both-Jo-Re-screen.dart';
import 'modules/user/feedback/presentaion/screens/send-view-feedback-rating-screen.dart';
import 'modules/user/fetch-user-MyBooking/presentation/screens/fetch-details-userBooking-hall-Screen.dart';
import 'modules/user/fetch-user-MyBooking/presentation/screens/fetch-userBooking-hall-screen.dart';
import 'modules/user/home-user/presentation/screens/homeScreen-user.dart';
import 'modules/user/inquiry/presentation/screens/send-and-view-user-inquiry.dart';
import 'modules/user/joys-hall/services-hall/services-joys-hall/presentation/screens/Joys-Hall-Services-screen.dart';
import 'modules/user/relieved-hall/services-hall/services-releved-hall/presentation/screens/relieved-hall.dart';
import 'modules/user/send-request-to-booking-Car/presentation/screens/user-request-to-booking-car.dart';
import 'modules/user/My-requests-CarOffice/presentation/screens/My-requests-CarOffice-Screen.dart';
import 'modules/user/update-booking-hall-user/presentation/screens/update-booking-hall-user-screen.dart';
import 'modules/user/user-notification/data/user-notification-dataSource.dart';
import 'modules/user/user-notification/presentation/controller/user-notification-controller.dart';
import 'modules/user/user-notification/presentation/screens/user-notification-screen.dart';
import 'modules/user/user-payment/presentation/screens/payment-user-screen.dart';
import 'modules/user/user-profile/presentation/screens/vieProfile-Client-screen.dart';
import 'modules/user/view-Mydatails-request-carOffice-forUser/presentation/screens/view-Mydatails-request-carOffice-screen.dart';
import 'modules/user/view-car-office-details/presentation/screens/view-car-office-details-screen.dart';
import 'modules/user/view-car-office/presentation/screens/view-car-office-screen.dart';
import 'modules/user/view-hall-policy/presentation/screens/view-hall-policy.dart';
import 'package:http/http.dart' as http;
// last addition


// إشعارات محلية
// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
// FlutterLocalNotificationsPlugin();
//
// const AndroidNotificationChannel channel = AndroidNotificationChannel(
//   'high_importance_channel',
//   'High Importance Notifications',
//   description: 'This channel is used for important notifications.',
//   importance: Importance.high,
// );

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   print("📩 Background: ${message.notification?.title} | ${message.notification?.body}");
// }
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

// تعريف قناة الإشعارات (ضرورية للأندرويد >= 8.0)
const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'high_importance_channel', // id
  'High Importance Notifications', // title
  description: 'This channel is used for important notifications.',
  importance: Importance.high,
);


Future<void> sendTokenToServer1(String userToken, String deviceToken) async {
  final response = await http.post(
    Uri.parse("${ApiConst.baseUrl}/save-device-token"),
    headers: {
      "Authorization": "Bearer $userToken",
      "Accept": "application/json",
    },
    body: {
      "device_token": deviceToken,
    },
  );

  print("✅ Device Token Sent!");
  print(response.body);
}
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // final deviceToken = await FirebaseMessaging.instance.getToken();
  // await sendTokenToServer1('4|dOmULgKxRMJClyGVcFX2na5ME0aV7TKjif0RmQ0t39804d27', deviceToken ?? "");


  await GetStorage.init();

  final box = GetStorage();
  //
  // box.remove('api_token');
  // box.remove('role');

  final String? token =box.read('api_token');//'4|dOmULgKxRMJClyGVcFX2na5ME0aV7TKjif0RmQ0t39804d27';//box.read('api_token');// '1|Iz5HdANDtzcwMnG0BSSAjKwEi7jayE6zSyzEFp0hc3a273be';//
  final String? role ='client'; //box.read('role');// 'client';//



// // حفظ التوكين في التخزين
//    box.write('api_token', token);
//   box.write('role', token);
  print('Token user ......: $token');

// تحديد الصفحة الابتدائية
  final String initialRoute;
  if (token != null && token.isNotEmpty) {
    switch (role) {
      case 'client':
        initialRoute = HomeUserScreen.name;
      //   break;
      // case 'owner':
      //   initialRoute = MyHallsAdminScreen.name;
      //   break;
      // case 'assistant':
      //   initialRoute = HallAssistantListPage.name;
      //   break;
      // case 'carSer':
      //   initialRoute = MyOfficesScreen.name;
        break;
      default:
        initialRoute = RejesterUserScreen.name;
    }
  } else {
    initialRoute = RejesterUserScreen.name;
  }

  // to stripe payment
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.merchantIdentifier = 'any string works';
  Stripe.publishableKey = 'pk_test_51RU1u3RL6N1AQkjGtonE5VlgavmsCVviy5Jt1cfQHvYPqCTWZ8qg3vVTqAlfhS2gElnGyS0PNWW3JfOIFPEMWKP8006hpbM3TX';
  await Stripe.instance.applySettings();
  //
  runApp(MyApp(initialRoute: initialRoute));
}
class MyApp extends StatelessWidget {
  final String initialRoute;

   MyApp({super.key, required this.initialRoute});
  // final box = GetStorage();
  // final token= '1|uBzXyNkIwDSKh5HdJXLICHrdHjqjP8bWIXnTQ9Klc561db79';//box.read('role');
  // final NotificationController notifController = Get.put(
  //   NotificationController(
  //     remoteDataSource: NotificationRemoteDataSource(
  //       baseUrl:ApiConst.baseUrl,
  //       token: "1|uBzXyNkIwDSKh5HdJXLICHrdHjqjP8bWIXnTQ9Klc561db79",
  //     ),
  //   ),
  // );
  @override
  Widget build(BuildContext context) {
    // // Foreground listener
    // FirebaseMessaging.onMessage.listen((message) {
    //   Get.snackbar(message.notification?.title ?? "New Notification",
    //       message.notification?.body ?? "");
    //   notifController.fetchAll();
    // });
    //
    // // Click listener (App in background / terminated)
    // FirebaseMessaging.onMessageOpenedApp.listen((message) {
    //   Get.to(() => NotificationsScreen());
    // });
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          elevation: 0,
          color: AppColors.fontOnLight.withOpacity(0.2),
          centerTitle: true,
          foregroundColor: AppColors.fontOnLight
        ),
      ),
      initialRoute:initialRoute,//HallAssistantListPage.name,//initialRoute,//ViewProfileCarSerScreen.name,//initialRoute,
      getPages: [
        JoysHallServicesScreen.page,
        //BothReHallServicesScreen.page
        BothJoysServicesScreen.page,
        BothRe_JoysHallServicesScreen.page,
        BothRelievedServicesScreen.page,
        HomeUserScreen.page,
        BookingUserScreen.page,
        ChatUserScreen.page,
        BothDetailsJoysReHallScreen.page,
        BothRe_JoysHallPhotoScreen.page,
        BothRe_JoysHallVideoScreen.page,
        //JoysAradaServicesScreen.page,
        ProtectionPhotogServicesScreen.page,
        CarServicesScreen.page,
        DecorJoysServicesScreen.page,
        HospitalityServicesScreen.page,
        PromoVideoServicesScreen.page,
        ChatUserScreen.page,
        BothDetailsJoysReHallScreen.page,
        RejesterUserScreen.page,
        SendFeedbackRatScreen.page,
        LoginClient.page,
        PaymentScreen.page,
        HomeUserCarOfficeScreen.page,
        UserCarOfficeDetailsScreen.page,
        UserMyRequestCarOfficeScreen.page,
        BookingCarUserPage.page,
        RelievedHallServicesScreen.page,
        PhotoJoysOrReleviedScreen.page,
        VedioJoysOrReleviedScreen.page,
        ViewHallPolicyScreen.page,
        ViewProfileClientScreen.page,
        UserBookingHallListPage.page,
        ViewMydatailsRequestCarOfficeScreen.page,
        BookingDetailsPage.page,
        UpdateUserHallBooking.page,
        ViewMydatailsRequestCarOfficeScreen.page
      ],
    );
  }
}


//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       GetMaterialApp(
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(
//           appBarTheme: AppBarTheme(
//             elevation: 0,
//             color: AppColors.fontOnLight.withOpacity(0.2),
//             centerTitle: true,
//             foregroundColor: AppColors.fontOnLight,
//           ),
//           //brightness: Brightness.dark
//         ),
//         //translations: AppTranslation(),
//         // locale: StorageHandler().locale,
//         initialRoute: RejesterUserScreen.name,//ChatUserScreen.name,//HomeHallAdminScreen
//         getPages: [
//           LougeInformationHallAdminScreen.page,
//           WaitHallAdminScreen.page,
//           LoginHallAdmin.page,
//           ChangePasswordAadminHallScreen.page,
//           VerificationHallAdminScreen.page,
//           EditProfileHallAdminScreen.page,
//          // HomeHallAdminScreen.page,
//           NotificationHallAdminScreen.page,
//           ViewProfileHallAdminScreen.page,
//           MyEmployeesHallAdminScreen.page,
//           JoysHallServicesScreen.page,
//           //BothReHallServicesScreen.page
//           BothJoysServicesScreen.page,
//           BothRe_JoysHallServicesScreen.page,
//           BothRelievedServicesScreen.page,
//           HomeUserScreen.page,
//           BookingUserScreen.page,
//           ChatUserScreen.page,
//           BothDetailsJoysReHallScreen.page,
//           BothRe_JoysHallPhotoScreen.page,
//           BothRe_JoysHallVideoScreen.page,
//           JoysAradaServicesScreen.page,
//           ProtectionPhotogServicesScreen.page,
//           CarServicesScreen.page,
//           DecorJoysServicesScreen.page,
//           HospitalityServicesScreen.page,
//           PromoVideoServicesScreen.page,
//           ChatUserScreen.page,
//           BothDetailsJoysReHallScreen.page,
//           RejesterUserScreen.page,
//           MyHallsAdminScreen.page,
//           SendFeedbackRatScreen.page,
//           LoginClient.page
//
//         ],
//
//       );
//
//   }
// }
//
//
//
//
//
//
//
//
//
//
//
//
//
//
// import 'package:flutter/material.dart';
// void main() {
//   runApp( MyApp());
// }
//
// class MyApp extends StatelessWidget {
//    MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home:LoginPage(),
//     );
//   }
// }
