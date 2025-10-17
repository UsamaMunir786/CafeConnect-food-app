import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tabaapp/pages/bottomnav.dart';
import 'package:tabaapp/pages/sigin_page.dart';
import 'package:tabaapp/services/notification_services.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formkey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController conformController = TextEditingController();

  //  FocusNode email = FocusNode();
  bool isEmailFocused = false;
  bool passwordIsVisibale = true;
  bool ConformPasswordIsVisibale = true;

  Future<void> SignUp(String email, String password) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      User? user = userCredential.user;

      // get fcm token

      NotificationService notificationService = NotificationService();
      String token = await notificationService.getDeviceToken();

      await FirebaseFirestore.instance.collection('Users').doc(user!.uid).set({
        'userId': user.uid,
        'name': nameController.text,
        'email': email,
        'fcmToken': token,
        'createdAt': DateTime.now(),
        
      });
      // Signup success, navigate to dashboard
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => BottomNav()),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(
            child: Text('success', style: TextStyle(fontSize: 18)),
          ),
          backgroundColor: Colors.green,
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("This email is already registered."),
            backgroundColor: Colors.red,
          ),
        );
      } else if (e.code == 'invalid-email') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Invalid email format."),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Signup failed: ${e.message}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  bool isChecked = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFA8B0),
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ClipPath(
                clipper: MyCliper(),
                child: Container(
                  height: 450,
                  width: double.infinity,
                  color: Color.fromARGB(255, 44, 0, 60),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        Text(
                          'Please Create your account.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                height: 35,
                                width: 320,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: TextFormField(
                                  controller: nameController,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(
                                      Icons.person,
                                      color: Colors.grey[400],
                                    ),
                                    hintText: "Name",
                                    // border: const OutlineInputBorder(),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              SizedBox(
                                width: 320,
                                height: 35,
                                child: TextFormField(
                                  controller: emailController,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(
                                      Icons.email,
                                      color:
                                          isEmailFocused
                                              ? Colors.orange
                                              : Colors.grey[400],
                                    ),
                                    // filled: true,
                                    hintText: "Email",
                                    fillColor: Colors.white,
                                    filled: true,

                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),

                                    // border: const OutlineInputBorder(),
                                    focusedBorder: const OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.orange,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(15),
                                      ),
                                    ),

                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10,
                                    ),
                                  ),
                                  //           validator: (value) {
                                  //             if (value == null || value.isEmpty) {
                                  //   return ;
                                  // } else if (!value.contains("@")) {
                                  //   return 'please enter a valid email';
                                  // }
                                  // return null;
                                  //           },
                                ),
                              ),
                              SizedBox(height: 20),
                              Container(
                                height: 35,
                                width: 320,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: TextFormField(
                                  obscureText: passwordIsVisibale,
                                  controller: passwordController,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(
                                      Icons.lock,
                                      color: Colors.grey[400],
                                    ),
                                    hintText: "Password",
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10,
                                    ),
                                    suffixIcon: IconButton(
                                      onPressed: (){
                                        setState(() {
                                          passwordIsVisibale = !passwordIsVisibale;
                                        });
                                      }, 
                                      icon: Icon(
                                        passwordIsVisibale 
                                         ? Icons.visibility_off
                                         : Icons.visibility,
                                         color: Colors.grey,
                                      )),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              Container(
                                height: 35,
                                width: 320,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: TextFormField(
                                  obscureText: ConformPasswordIsVisibale,
                                  controller: conformController,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                  decoration: InputDecoration(
                                    prefixIcon: Icon(
                                      Icons.lock,
                                      color: Colors.grey[400],
                                    ),
                                    hintText: "Conform password",
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10,
                                    ),
                                    suffixIcon: IconButton(
                                      onPressed: (){
                                        setState(() {
                                          ConformPasswordIsVisibale = !ConformPasswordIsVisibale;
                                        });
                                        
                                      }, 
                                      icon: Icon(
                                        ConformPasswordIsVisibale
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                        color: Colors.grey,
                                      )),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  SizedBox(width: 40),
                                  Text(
                                    'if you have already signup then,',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  SizedBox(width: 12),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => SignUpPage(),
                                        ),
                                      );
                                    },
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => SiginPage(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        'Login?',
                                        style: TextStyle(
                                          color: Colors.lightBlue,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () async {
                  if (nameController.text.isEmpty ||
                      emailController.text.isEmpty ||
                      passwordController.text.isEmpty ||
                      conformController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Please fill all the fields"),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  } else if (!emailController.text.contains('@')) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Please enter the valid email"),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  } else if (passwordController.text.length < 6) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Please enter the password at_least 6 character",
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  } else if (passwordController.text !=
                      conformController.text) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Password should not be match"),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }
                  //  if(_formkey.currentState!.validate()) {
                  //      await SignUp(name, email, password);
                  //  }

                  await SignUp(emailController.text, passwordController.text);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 44, 0, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  maximumSize: const Size(210, 50),
                ),

                child: const Center(
                  child: Text(
                    "SIGN Up",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MyCliper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0.0, size.height - 40);

    var firstControlPoint = Offset(size.width, size.height);
    var firstEndPoint = Offset(size.width, size.height - 140.0);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    var secondControlPoint = Offset(size.width, size.height);
    var secondEndPoint = Offset(size.width, size.height);
    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0.0);
    // path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
