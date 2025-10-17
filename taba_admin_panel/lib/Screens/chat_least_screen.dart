import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taba_admin_panel/Screens/chat_view_screen.dart';

class AdminChatListScreen extends StatelessWidget {
  const AdminChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adminId = FirebaseAuth.instance.currentUser!.uid;
    print("Admin ID: $adminId");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chats with Users"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
    .collection('Chats')
    .where('adminId', isEqualTo: adminId)
    // .orderBy('timestamp', descending: true)
    .snapshots(),
  builder: (context, snapshot) {
    if (!snapshot.hasData) {
      return const Center(child: CircularProgressIndicator());
    }

    final chatDocs = snapshot.data!.docs;

    if (chatDocs.isEmpty) {
      return const Center(child: Text("No Chats Found"));
    }

    return ListView.builder(
      itemCount: chatDocs.length,
      itemBuilder: (context, index) {
        final doc = chatDocs[index];
        final data = doc.data() as Map<String, dynamic>;
        final userId = data['userId'] ?? 'Unknown';
        final lastMsg = data['lastMessage'] ?? '';
        final timestamp = data['timestamp'] ;
        return ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: Text("User ID: $userId"),
          subtitle: Text(lastMsg),
          trailing: timestamp != null
      ? Text(
          TimeOfDay.fromDateTime(timestamp.toDate()).format(context),
          style: TextStyle(fontSize: 12),
        )
      : null,
          onTap: () {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (_) => AdminChatScreen(
            //       otherUserId: userId,
            //       chatDocId: doc.id,
            //     ),
            //   ),
            // );
          },
        );
      },
    );
  },
),

    );
  }
}
