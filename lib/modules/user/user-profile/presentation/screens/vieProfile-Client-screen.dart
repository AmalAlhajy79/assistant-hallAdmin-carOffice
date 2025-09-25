import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import '../../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../../core/core_components/app_scaffold.dart';
import '../../../../../core/consts/api_const.dart';
import '../../../auth/login-Client/presentation/screens/LoginClient.dart';
import '../../../auth/rejester/rejester-user/presentation/controller/rejester-user/rejester-user-controller.dart';
import '../../../auth/rejester/rejester-user/presentation/screens/rejester-user-screen.dart';
import '../../../home-user/presentation/components/bottomNavigation.dart';
import '../controller/vieProfile-client/vieProfile-client-Controller.dart';
import '../controller/vieProfile-client/vieProfile-client-binding.dart';
class ViewProfileClientScreen extends StatelessWidget {
  static const name = '/ViewProfileClientScreen';
  static final page = GetPage(
      name: name,
      page: () => ViewProfileClientScreen(),
      binding: ViewProfileUserBinding());

  final ViewProfileUserController controller =
  Get.put(ViewProfileUserController());

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return AppScaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        final user = controller.userProfile.value;

        if (user == null) return const SizedBox();

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 16.w,
                color: AppColors.zayteGamiq,
                padding: EdgeInsets.symmetric(horizontal: 3.w),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: (){ Get.back();},
                      icon: const Icon(Icons.arrow_back_ios_new,
                          color: Colors.white),
                    ),
                    SizedBox(width: 22.w),
                    TextUtiles(
                      title: "My Profile",
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                      colorTextStyle: Colors.white,
                    ),
                    const Spacer(flex: 2),
                  ],
                ),
              ),


              Padding(
                padding: EdgeInsets.only(top: 6.w),
                child: Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 48,
                        backgroundImage: user.photo.isNotEmpty
                            ? NetworkImage(ApiConst.urlImage + user.photo)
                            : null,
                        backgroundColor: Colors.grey.shade300,
                        child: user.photo.isEmpty
                            ? const Icon(Icons.person,
                            size: 42, color: Colors.white)
                            : null,
                      ),
                      const SizedBox(height: 7),
                      Text(
                        user.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                       SizedBox(height: 4.w),

                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ✅ معلومات المستخدم
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  children: [
                    _buildProfileItem(Icons.email, "Email", user.email),
                    _buildProfileItem(Icons.phone, "Phone", user.number),
                    _buildProfileItem(
                        Icons.location_on, "Location", user.location),

                  ],
                ),
              ),

               SizedBox(height:12.w),

              // ✅ تسجيل الخروج
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 20),
                child: GestureDetector(
                  onTap: () {
                    final box = GetStorage();
                    box.remove('api_token');
                    Get.offAllNamed(RejesterUserScreen.name);
                  },
                  child: Container(
                    padding:  EdgeInsets.symmetric(
                        vertical: 14, horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.zayteFateh2,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                         Icon(Icons.logout_outlined, color: Colors.blueGrey),
                        const SizedBox(width: 10),
                         Text(
                          'Log Out',
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        );
      }),
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsets.only(left: 7.w, right: 8.w, bottom: 3.w),
      //   child: UserBottomNavigationBar(),
      // ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value,
      {Color iconColor = Colors.blueGrey}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 1),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        //borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    )),
                 SizedBox(height: 2.w),
                Text(value,
                    style: const TextStyle(
                      fontSize: 16.4,
                      fontWeight: FontWeight.w500,
                      color: Colors.black54,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
