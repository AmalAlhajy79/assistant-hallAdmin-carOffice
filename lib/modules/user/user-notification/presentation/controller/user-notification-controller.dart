import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/user-notification-dataSource.dart';
import '../../data/user-notification-model.dart';
import '../screens/user-notification-screen.dart';

class NotificationController extends GetxController {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationController({required this.remoteDataSource});

  var notifications = <NotificationModel>[].obs;
  var unreadCount = 0.obs;
  var isLoading = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();

    // أول مرة يجلب الإشعارات والعداد
    await fetchAll();

    // listener أثناء فتح التطبيق
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {

      //
      print("🔥🔥 New FCM Message Received 🔥🔥");
      print("Message ID: ${message.messageId}");
      print("From: ${message.from}");
      print("Category: ${message.category}");
      print("CollapseKey: ${message.collapseKey}");

      // اطبع بيانات الـ notification
      if (message.notification != null) {
        print("📢 Notification Title: ${message.notification?.title}");
        print("📢 Notification Body: ${message.notification?.body}");
      }

      // اطبع البيانات (data payload)
      if (message.data.isNotEmpty) {
        print("📦 Data Payload: ${message.data}");
      } else {
        print("📦 Data Payload: EMPTY");
      }



      //

      // أظهر Snackbar دائماً سواء Data أو Notification
      Get.snackbar(
        message.notification?.title ?? message.data['title'] ?? "New Notification",
        message.notification?.body ?? message.data['body'] ?? "",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.blueAccent,
        colorText: Colors.white,
      );

      // دمج بيانات notification + data
      final Map<String, dynamic> data =
      message.data.map((k, v) => MapEntry(k, v?.toString()));

      final NotificationModel newNotif = NotificationModel(
        id: int.tryParse(data['id'] ?? '') ??
            0, // إذا لم يوجد id من السيرفر سيكون 0
        userId: int.tryParse(data['user_id'] ?? '') ?? 0,
        title: data['title'] ?? message.notification?.title ?? '',
        body: data['body'] ?? message.notification?.body ?? '',
        type: data['type'],
        isRead: false,
        createdAt: DateTime.now(),
      );

      // أضف الإشعار محلياً
      notifications.insert(0, newNotif);

      // حدّث عداد unread
      unreadCount.value = notifications.where((n) => !n.isRead).length;
    });

    // FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    //   // إشعار محلي سريع
    //   Get.snackbar(
    //     message.notification?.title ?? "New Notification",
    //     message.notification?.body ?? "",
    //     snackPosition: SnackPosition.TOP,
    //     backgroundColor: Colors.blueAccent,
    //     colorText: Colors.white,
    //   );
    //
    //   final Map<String, dynamic> data =
    //   message.data.map((k, v) => MapEntry(k, v?.toString()));
    //
    //   final NotificationModel newNotif = NotificationModel(
    //     id: int.tryParse(data['id'] ?? '') ?? 0,
    //     userId: int.tryParse(data['user_id'] ?? '') ?? 0,
    //     title: data['title'] ?? message.notification?.title ?? '',
    //     body: data['body'] ?? message.notification?.body ?? '',
    //     type: data['type'],
    //     isRead: false, // أي إشعار جديد = غير مقروء
    //     createdAt: DateTime.now(),
    //   );
    //
    //   // أضف الإشعار محلياً
    //   notifications.insert(0, newNotif);
    //
    //   // 🔴 مباشرة زيد العداد
    //  // unreadCount.value++;
    //
    //   // (اختياري) بعد فترة قصيرة أو بالخلفية تأكد من السيرفر
    //   //fetchAll();
    // });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      Get.to(() => NotificationsScreen());
    });
  }

  Future<void> fetchAll() async {
    try {
      isLoading.value = true;
      notifications.value = await remoteDataSource.fetchNotifications();
      unreadCount.value = await remoteDataSource.fetchUnreadCount();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markAllAsRead() async {
    try {
      for (var n in notifications.where((e) => !e.isRead)) {
        await remoteDataSource.markAsRead(n.id);
      }

      // حدث القائمة محلياً
      notifications.value = notifications.map((n) {
        return NotificationModel(
          id: n.id,
          userId: n.userId,
          title: n.title,
          body: n.body,
          type: n.type,
          isRead: true,
          createdAt: n.createdAt,
        );
      }).toList();


      unreadCount.value = 0;
    } catch (e) {
      print("❌ Error marking all as read: $e");
    }
  }
}
