import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:tabaapp/main.dart';
import 'package:tabaapp/pages/profile.dart';
import 'package:tabaapp/services/fcm_service.dart';
import 'package:tabaapp/services/notification_screen.dart';

class NotificationService {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  //for notification request
  void requestNotificationPermission() async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      sound: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('user granted permission');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      print('user pervisional granted permission');
    } else {
      Get.snackbar(
        'Notification Permission denied',
        'Please allow Notification to recieve update',
        snackPosition: SnackPosition.BOTTOM,
      );

      Future.delayed(const Duration(seconds: 2), () {
        AppSettings.openAppSettings(type: AppSettingsType.notification);
      });
    }
  }

  Future<String> getDeviceToken() async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    String? token = await messaging.getToken();
    print("Token: $token");
    return token!;
  }

  // initialize
  void initLocalNotification(
    BuildContext context,
    RemoteMessage message,
  ) async {
    var androidInitSetting = const AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    var initializationSetting = InitializationSettings(
      android: androidInitSetting,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSetting,
      onDidReceiveNotificationResponse: (payload) {
        handleMessage(context, message);
      },
    );
  }

  // firebase init
  void firebaseInit(BuildContext context) {
    FirebaseMessaging.onMessage.listen((message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification!.android;

      if (kDebugMode) {
        print('Notification title: ${notification!.title}');
        print('Notification body: ${notification.body}');
        // print('data: ${message.data}');
      }

      // android
      if (Platform.isAndroid) {
        initLocalNotification(context, message);

        showNotification(message);
      }
    });
  }

  // function to show notification
  Future<void> showNotification(RemoteMessage message) async {
    AndroidNotificationChannel channel = AndroidNotificationChannel(
      message.notification!.android!.channelId.toString(),
      message.notification!.android!.channelId.toString(),
      importance: Importance.high,
      showBadge: true,
      playSound: true,
    );

    // android setting
    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          channel.id.toString(),
          channel.name.toString(),
          channelDescription: 'Channel Description',
          importance: Importance.high,
          priority: Priority.high,
          playSound: true,
          sound: channel.sound,
        );

    // merge notification
    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
    );

    //show notification
    Future.delayed(Duration.zero, () {
      _flutterLocalNotificationsPlugin.show(
        0,
        message.notification!.title.toString(),
        message.notification!.body.toString(),
        notificationDetails,
        payload: 'my_data',
      );
    });
  }

  //background and terminated
  Future<void> setupIntractMessage(BuildContext context) async {
    //background state
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      handleMessage(context, message);
    });

    //terminated state
    FirebaseMessaging.instance.getInitialMessage().then((
      RemoteMessage? message,
    ) {
      if (message != null && message.data.isNotEmpty) {
        handleMessage(context, message);
      }
    });
  }

  //handle message
  Future<void> handleMessage(
    BuildContext context,
    RemoteMessage message,
  ) async {
    print(
      'Navigate to appointments screen. hit here to handle the message. Message data ${message.data}',
    );

    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (_) => NotificationScreen(message: message)),
    );

    //for specific screen

    // if(message.data['screen'] == 'cart'){
    //      navigatorKey.currentState?.push(MaterialPageRoute(builder: (_)=>ProfilePage()));
    // }else{
    //   navigatorKey.currentState?.push(MaterialPageRoute(builder: (_)=>NotificationScreen(message: message)));
    // }
  }

  // NotificationService._();
  // static final NotificationService instance = NotificationService._();

  // final _messaging = FirebaseMessaging.instance;
  // final _localNotifications = FlutterLocalNotificationsPlugin();
  // bool _isFlutterLocalNotificationsInitialized = false;

  // Future<void> initialize() async {
  //   // Step 1: Request permission
  //   await _requestPermission();

  //   // Step 2: Setup local notifications
  //   await _setupFlutterNotifications();

  //   // Step 3: Setup message handlers
  //   await _setupMessageHandlers();

  //   // Step 4: Get and print FCM token
  //   final token = await _messaging.getToken();
  //   print('📲 FCM Token: $token');
  // }

  // Future<void> _requestPermission() async {
  //   final settings = await _messaging.requestPermission(
  //     alert: true,
  //     badge: true,
  //     sound: true,
  //   );
  //   print('🔐 Permission status: ${settings.authorizationStatus}');
  // }

  // Future<void> _setupFlutterNotifications() async {
  //   if (_isFlutterLocalNotificationsInitialized) return;

  //   const channel = AndroidNotificationChannel(
  //     'high_importance_channel', // must match manifest & notification payload
  //     'High Importance Notifications',
  //     description: 'This channel is used for important notifications.',
  //     importance: Importance.high,
  //   );

  //   await _localNotifications
  //       .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
  //       ?.createNotificationChannel(channel);

  //   const initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');

  //   final initializationSettings = InitializationSettings(
  //     android: initializationSettingsAndroid,
  //   );

  //   await _localNotifications.initialize(
  //     initializationSettings,
  //     onDidReceiveNotificationResponse: (details) {
  //       print("🟡 Notification tapped: ${details.payload}");
  //     },
  //   );

  //   _isFlutterLocalNotificationsInitialized = true;
  // }

  // Future<void> showNotification(RemoteMessage message) async {
  //   RemoteNotification? notification = message.notification;
  //   AndroidNotification? android = message.notification?.android;

  //   if (notification != null && android != null) {
  //     await _localNotifications.show(
  //       notification.hashCode,
  //       notification.title,
  //       notification.body,
  //       NotificationDetails(
  //         android: AndroidNotificationDetails(
  //           'high_importance_channel',
  //           'High Importance Notifications',
  //           channelDescription: 'This channel is used for important notifications.',
  //           importance: Importance.high,
  //           priority: Priority.high,
  //           icon: '@mipmap/ic_launcher',
  //         ),
  //       ),
  //       payload: message.data.toString(),
  //     );
  //   }
  // }

  // Future<void> _setupMessageHandlers() async {
  //   // ✅ Foreground
  //   FirebaseMessaging.onMessage.listen((message) {
  //     print("🔵 Foreground message: ${message.notification?.title}");
  //     showNotification(message);
  //   });

  //   // ✅ App opened from background
  //   FirebaseMessaging.onMessageOpenedApp.listen((message) {
  //     print("🟠 Notification opened from background");
  //     _handleBackgroundMessage(message);
  //   });

  //   // ✅ App launched from terminated state
  //   final initialMessage = await _messaging.getInitialMessage();
  //   if (initialMessage != null) {
  //     print("🟢 App launched from notification (terminated)");
  //     _handleBackgroundMessage(initialMessage);
  //   }
  // }

  // void _handleBackgroundMessage(RemoteMessage message) {
  //   final type = message.data['type'];
  //   final id = message.data['id'];
  //   print("🔗 Navigate to screen: type=$type, id=$id");
  //   // Navigate to specific screen if needed
  // }
}
