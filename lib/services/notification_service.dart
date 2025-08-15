import 'package:aixsense/theme.dart';
import 'package:flutter/material.dart'; // KORREKTUR: Fehlender Import hinzugefügt
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static final NotificationService _notificationService =
      NotificationService._internal();

  factory NotificationService() {
    return _notificationService;
  }

  NotificationService._internal();

  Future<void> init() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(risingChannel);

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(alertChannel);
    
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static const AndroidNotificationChannel risingChannel = AndroidNotificationChannel(
    'rising_channel',
    'Rising Level Notifications',
    description: 'Channel for notifications about rising creatinine levels.',
    importance: Importance.defaultImportance,
    playSound: true,
  );

  static const AndroidNotificationChannel alertChannel = AndroidNotificationChannel(
    'alert_channel',
    'High Priority Alerts',
    description: 'Channel for critical pattern detection alerts.',
    importance: Importance.max,
    playSound: true,
    enableVibration: true,
    ledColor: AixSenseTheme.alertCoral,
    enableLights: true,
  );

  Future<void> showRisingNotification() async {
    await flutterLocalNotificationsPlugin.show(
      1,
      'Creatinine Level Rising',
      'A gradual rise in creatinine levels has been detected in the demo data.',
      NotificationDetails(
        android: AndroidNotificationDetails(
          risingChannel.id,
          risingChannel.name,
          channelDescription: risingChannel.description,
          color: Colors.orangeAccent,
          icon: '@mipmap/ic_launcher',
        ),
      ),
    );
  }

  Future<void> showAlertNotification() async {
    await flutterLocalNotificationsPlugin.show(
      2,
      '!! ALERT: AKI Pattern Detected !!',
      'A significant creatinine spike (≥3 mg/L in 48h) was detected. Please review the demo data.',
      NotificationDetails(
        android: AndroidNotificationDetails(
          alertChannel.id,
          alertChannel.name,
          channelDescription: alertChannel.description,
          color: AixSenseTheme.alertCoral,
          icon: '@mipmap/ic_launcher',
          priority: Priority.high,
          importance: Importance.max,
          styleInformation: const BigTextStyleInformation(''),
        ),
      ),
    );
  }
}