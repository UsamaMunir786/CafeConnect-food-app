
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taba_admin_panel/Constants/colors.dart';
import 'package:taba_admin_panel/Constants/text.dart';
import 'package:taba_admin_panel/Constants/utils.dart';
import 'package:taba_admin_panel/Screens/mainscreen.dart';
import 'package:taba_admin_panel/State/admin_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController(); 
  bool ispasswordvisible = true;
  bool isLoading = false;

  String? emailErrorText;
  String? passwordErrorText;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = Provider.of<AuthState>(context).isLoading;
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xffd7e9f6), Color.fromARGB(200, 27, 86, 42)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Container(
                  height: size.height * 0.8,
                  width: size.width * 0.6,
                  decoration: BoxDecoration(
                    color: AppConstants.secondaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: size.height * 0.03),
                      SizedBox(
                        child: Image.asset(
                          'assets/images/food_adminlogo.png',
                          height: size.height * 0.2,
                          width: size.width * 0.2,
                          fit: BoxFit.contain,
                        ),
                      ),
                      // SizedBox(height: size.height * 0.02),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryColor,
                          ),
                          // style: AppTexts.headingsBlack,
                        ),
                      ),
                      // SizedBox(height: size.height * 0.02),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'to get started',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w500,
                            color: AppConstants.primaryColor,
                          ),
                        ),
                      ),
                      SizedBox(height: size.height * 0.02),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'Email',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppConstants.primaryColor,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: size.height * 0.01),
                          SizedBox(
                            width: size.width * 0.4,
                            child: TextField(
                              controller: emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                isDense: true,
                                hintText: 'Enter your email',

                                // hintStyle: AppTexts.mediumText,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                    width: 1.5,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: AppConstants.primaryColor,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: size.height * 0.03),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'Password',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppConstants.primaryColor,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: size.height * 0.01),
                          SizedBox(
                            width: size.width * 0.4,
                            child: TextField(
                              controller: passwordController,
                              obscureText: ispasswordvisible,
                              decoration: InputDecoration(
                                isDense: true,
                                hintText: 'Enter your Password',
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                    width: 1.5,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: AppConstants.primaryColor,
                                    width: 1.5,
                                  ),
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      ispasswordvisible = !ispasswordvisible;
                                    });
                                  },
                                  icon: Icon(
                                    ispasswordvisible
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: AppConstants.primaryColor,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: size.height * 0.05),
                      SizedBox(
                        width: size.width * 0.4,
                        height: size.height * 0.07,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppConstants.btn2color,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed:
                              isLoading
                                  ? null
                                  : () async {
                                    if (emailController.text.isEmpty ||
                                        passwordController.text.isEmpty) {
                                      Utils.customSnackBar(
                                        context,
                                        'Please Provide all details',
                                        backgroundColor:
                                            AppConstants.errorColor,
                                      );
                                      return;
                                    }

                                    setState(() {
                                      emailErrorText = null;
                                      passwordErrorText = null;
                                    });

                                    try {
                                      await Provider.of<AuthState>(
                                        context,
                                        listen: false,
                                      ).loginAdmin(
                                        email: emailController.text.trim(),
                                        password: passwordController.text,
                                      );

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) => const Mainscreen(),
                                        ),
                                      );
                                    } 
                                     catch (e) {
                                      Utils.customSnackBar(
                                        context,
                                        'wrong credientials',
                                        backgroundColor:
                                            AppConstants.errorColor,
                                      );
                                    }
                                  },
                          child:
                              isLoading
                                  ? const CircularProgressIndicator()
                                  : const FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      'Login',
                                      style: AppTexts.elevatedButtonWhite,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
