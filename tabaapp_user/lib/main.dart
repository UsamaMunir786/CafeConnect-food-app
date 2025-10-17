import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:tabaapp/Constants/payment_api.dart';
import 'package:tabaapp/State/admin_state.dart';
import 'package:tabaapp/State/foodItem_state.dart';
import 'package:tabaapp/firebase_options.dart';
import 'package:tabaapp/pages/splach_screen.dart';
import 'package:tabaapp/services/fcm_service.dart';
import 'package:tabaapp/services/notification_controller.dart';
import 'package:tabaapp/services/notification_services.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // await NotificationService.instance.showNotification(message);

  // print("🔔 Handling a background message: ${message.messageId}");
}
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler); 
  // await NotificationService.instance.initialize();

  await setUp();

  runApp(const MyApp());
}

Future<void> setUp() async{
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = stripPublishablekey;
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
NotificationService notiNotificationService = NotificationService();

@override
  void initState(){
    super.initState();
    notiNotificationService.requestNotificationPermission();
    notiNotificationService.getDeviceToken();
    FcmService.firebaseInit();
    notiNotificationService.firebaseInit(context);
    notiNotificationService.setupIntractMessage(context);
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AddItemState()),
        ChangeNotifierProvider(create: (_) => AdminState()),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        title: 'Taba App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: SplashScreen(),
      ),
    );
  }
}

