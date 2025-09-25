
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/screens/homeScreen-user.dart';
import '../../../../../../core/consts/api_const.dart';
import '../../../../../../core/network/network_helper.dart';
import '../../../rejester/rejester-user/presentation/controller/rejester-user/rejester-user-controller.dart';
import 'package:http/http.dart' as http;
class LoginHallAdminDataSource{
Future<void> login_User({
  required String email,
  required String password,
}) async {
  var response = await NetworkHelper().post(
    ApiConst.loginHallAdmin,
    body: {
      'email': email,
      'password': password,
    },
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    print('.............response.........');
    print(response.data.toString());

    // استخراج توكين المستخدم من JSON
    final userToken = response.data['token'];
print('userToken .......: $userToken');
    // استخراج توكين الجهاز من FirebaseMessaging
    final deviceToken = await FirebaseMessaging.instance.getToken();
    print("📱 Device Token: $deviceToken");

    // خزّن التوكين في GetStorage
    final box = GetStorage();
    box.write('api_token', userToken);
    box.write('role', 'client');

    // ابعت device_token للسيرفر مع توكين المستخدم بالهيدر
    await sendTokenToServer1(userToken, deviceToken ?? "");

    // // التوجيه لواجهة المستخدم
    // Get.toNamed(HomeUserScreen.name);
  }
}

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
}

