import 'package:firebase_messaging/firebase_messaging.dart';

class Firebasemessaging {
  static FirebaseMessaging messaging = FirebaseMessaging.instance;

  static Future<void> init() async {
    await messaging.requestPermission();
    String? token = await messaging.getToken();
    print('Firebase Messaging Token: $token');
  }
}
