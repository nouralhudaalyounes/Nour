import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import '../screen/home_page.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("🔔 رسالة في الخلفية: ${message.notification?.title}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // تهيئة الاستماع في الخلفية
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // طلب صلاحية الإشعارات (مطلوب في iOS فقط، لكن آمن تضيفه)
  await FirebaseMessaging.instance.requestPermission();

  // الحصول على التوكن
  String? token = await FirebaseMessaging.instance.getToken();
  print("📱 FCM Token: $token");

  // استقبال الإشعارات أثناء فتح التطبيق
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print("📨 إشعار مباشر: ${message.notification?.title}");
  });

  // عند فتح التطبيق من الإشعار
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    print("📬 فتح من إشعار: ${message.notification?.title}");
  });

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
