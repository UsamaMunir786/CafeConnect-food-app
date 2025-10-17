import 'package:flutter/material.dart';
import 'package:tabaapp/Constants/text.dart';
import 'package:tabaapp/State/admin_state.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final _auth = AdminState();
  final email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Enter email to send you a password reset email', style: AppTexts.headingsBlack,),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: TextField(
              
              controller: email,
              decoration: InputDecoration(
                
                label: Text('Email'),
                hintText: 'enter email',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 10,),
          ElevatedButton(
            onPressed: () async {
              final userEmail = email.text.trim();

              final result = await _auth.sendPasswordResetLink(userEmail);

              if (result == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Password reset link sent successfully'),
                  ),
                );
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(result)), 
                );
              }
            },
            
            child: Text('Send Email'),
          ),
        ],
      ),
    );
  }
}
