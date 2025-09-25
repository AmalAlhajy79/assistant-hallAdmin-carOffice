import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';

import '../../../../../core/consts/app_colors.dart';
import '../controller/user-notification-controller.dart';

class NotificationsScreen extends StatelessWidget {
  final NotificationController controller = Get.find<NotificationController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Notifications",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Padding(
          padding:  EdgeInsets.only(left: 4.w),
          child: Icon(Icons.arrow_back_ios,color: Colors.black87,),
        )),
        backgroundColor: AppColors.zayteFateh,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.notifications.isEmpty) {
          return const Center(child: Text("No notifications"));
        }
        return Padding(
          padding:  EdgeInsets.only(left: 3.w,right: 3.w,top: 5.w),
          child: ListView.builder(
            itemCount: controller.notifications.length,
            itemBuilder: (context, index) {
              final notif = controller.notifications[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 5, vertical:8),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                color: notif.isRead ? Colors.white : Colors.blue.shade50,
                child: ListTile(
                  leading:  Icon(Icons.notifications_active,
                      color: AppColors.zayteFateh),
                  title: Text(
                    notif.title,
                    style:  TextStyle(fontWeight: FontWeight.w500,color: AppColors.zayteGamiq,fontSize: 16.5),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 4),
                      Text(notif.body),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today,
                              size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            "${notif.createdAt.year}-${notif.createdAt.month.toString().padLeft(2, '0')}-${notif.createdAt.day.toString().padLeft(2, '0')} – ${notif.createdAt.hour.toString().padLeft(2, '0')}:${notif.createdAt.minute.toString().padLeft(2, '0')}",
                            style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                  onTap: () {
                    // هنا يمكنك إضافة أي حدث عند الضغط على الكرت
                  },
                ),
              );

              //   Card(
              //   color: notif.isRead ? Colors.white : Colors.blue.shade50,
              //   child: ListTile(
              //     title: Text(notif.title),
              //     subtitle: Text(notif.body),
              //     trailing: Text("${notif.createdAt.hour}:${notif.createdAt.minute}", style: const TextStyle(fontSize: 12)),
              //   ),
              // );
            },
          ),
        );
        // return ListView.builder(
        //   itemCount: controller.notifications.length,
        //   itemBuilder: (context, index) {
        //     final notif = controller.notifications[index];
        //     return Card(
        //       color: notif.isRead ? Colors.white : Colors.blue.shade50,
        //       child: ListTile(
        //         title: Text(notif.title),
        //         subtitle: Text(notif.body),
        //         trailing: Text(
        //           "${notif.createdAt.hour}:${notif.createdAt.minute}",
        //           style: const TextStyle(fontSize: 12),
        //         ),
        //       ),
        //     );
        //   },
        // );
      }),
    );
  }
}
