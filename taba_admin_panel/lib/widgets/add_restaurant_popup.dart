import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taba_admin_panel/Constants/colors.dart';
import 'package:taba_admin_panel/Constants/text.dart';
import 'package:taba_admin_panel/Constants/utils.dart';
import 'package:taba_admin_panel/State/admin_state.dart';

class AddNewAdminPopUp extends StatefulWidget {
  const AddNewAdminPopUp({super.key});
  @override
  State<AddNewAdminPopUp> createState() => _AddNewAdminPopUpState();
}

class _AddNewAdminPopUpState extends State<AddNewAdminPopUp> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController rolecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  bool ispasswordvisible = true;
  @override
  Widget build(BuildContext context) {
    final isLoading = Provider.of<AuthState>(context).isLoading;
    final state = Provider.of<AuthState>(context, listen: false);
    Size size = MediaQuery.of(context).size;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Container(
        padding: EdgeInsets.all(20),
        width: 400,
        height: 480,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text('Add Admin', style: AppTexts.headingsBlack)],
            ),
            Text('Name', style: AppTexts.bodyBlack),
            SizedBox(height: size.height * 0.01),
            TextField(
              controller: namecontroller,
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Enter Restaurant Name',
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
            // CustomTextfield(label: 'Enter Name', controller: namecontroller),
            SizedBox(height: size.height * 0.02),
            Text('Email', style: AppTexts.bodyBlack),
            SizedBox(height: size.height * 0.01),
            TextField(
              controller: emailcontroller,
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Enter Restaurant Email',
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
            // CustomTextfield(label: 'Enter Email', controller: emailcontroller),
            SizedBox(height: size.height * 0.02),
            Text('Password', style: AppTexts.bodyBlack),
            SizedBox(height: size.height * 0.01),
            TextField(
              controller: passwordcontroller,
              obscureText: ispasswordvisible,
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Enter Restaurant Password',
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
                    ispasswordvisible ? Icons.visibility_off : Icons.visibility,
                    color: AppConstants.primaryColor,
                    size: 18,
                  ),
                ),
              ),
            ),
            SizedBox(height: size.height * 0.02),
            Text('Role', style: AppTexts.bodyBlack),
            SizedBox(height: size.height * 0.01),
            TextField(
              controller: rolecontroller,
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Enter Restaurant Role',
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
            SizedBox(height: size.height * 0.05),
            SizedBox(
              width: size.width * 4,
              height: size.height * .07,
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
                          if (namecontroller.text.isEmpty ||
                              emailcontroller.text.isEmpty ||
                              passwordcontroller.text.isEmpty) {
                            Utils.customSnackBar(
                              context,
                              'Please fill all the fields',
                              backgroundColor: Colors.red.shade400,
                            );
                            return;
                          }
                          try {
                            await state.registerUser(
                              username: namecontroller.text,
                              email: emailcontroller.text,
                              password: passwordcontroller.text,
                              role: rolecontroller.text,
                            );
                            Utils.customSnackBar(
                              context,
                              'Restaurant Added Successfully!',
                              backgroundColor: Colors.green.shade400,
                            );
                            Navigator.pop(context);
                          } on FirebaseAuthException catch (e) {
                            Utils.customSnackBar(
                              context,
                              e.toString(),
                              backgroundColor: Colors.red.shade400,
                            );
                          }
                        },
                child:
                    isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                          'Add Restaurant',
                          style: TextStyle(color: Colors.white),
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
