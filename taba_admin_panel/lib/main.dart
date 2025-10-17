import 'package:cloudinary_url_gen/cloudinary.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taba_admin_panel/Screens/access_token.dart';
import 'package:taba_admin_panel/Screens/login_screen.dart';
import 'package:taba_admin_panel/Screens/mainscreen.dart';
import 'package:taba_admin_panel/State/add_item_state.dart';
import 'package:taba_admin_panel/State/admin_state.dart';
import 'package:taba_admin_panel/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Cloudinary.fromCloudName(cloudName: 'dcuxllwmz');
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthState()),
        ChangeNotifierProvider(create: (_) => AddItemState()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Taba Admin',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: Authentication(),
      ),
    );
  }
}

class Authentication extends StatefulWidget {
  const Authentication({super.key});

  @override
  State<Authentication> createState() => _AuthenticationState();
}

class _AuthenticationState extends State<Authentication> {
  @override
  Widget build(BuildContext context) {
    if (FirebaseAuth.instance.currentUser != null) {
      return Mainscreen();
    } else {
      return LoginScreen();
    }
  }
}
