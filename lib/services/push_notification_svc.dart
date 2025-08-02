import 'dart:developer' as logger;

import 'package:firebase_messaging/firebase_messaging.dart';

class PushNotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  Future initialize() async {
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
     
     logger.log('User granted permission: ${settings.authorizationStatus}');
    _fcm.getToken().then((value) => logger.log("FCM Token $value"));
  }
}
