// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:tabaapp/pages/chat_screen_detaile.dart';
// import 'user_chat_screen.dart'; // Import your chat screen

// class UserPanelScreen extends StatelessWidget {
//   const UserPanelScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final currentUserId = FirebaseAuth.instance.currentUser!.uid;

//     // Set your admin UID (can come from Firebase later if needed)
//     const adminUid = 'ADMIN_UID_HERE'; // Replace this with actual UID

//     return Scaffold(
//       appBar: AppBar(title: Text('Welcome Staff')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // Existing buttons / options

//             // 🔵 Chat Button
//             ElevatedButton.icon(
//               icon: Icon(Icons.chat),
//               label: Text("Chat with Admin"),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => ChatScreen(otherUserId: adminUid),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
