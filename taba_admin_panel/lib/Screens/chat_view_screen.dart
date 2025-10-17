// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class AdminChatScreen extends StatefulWidget {

//   const AdminChatScreen({super.key});

//   @override
//   _AdminChatScreenState createState() => _AdminChatScreenState();
// }

// class _AdminChatScreenState extends State<AdminChatScreen> {
//   final TextEditingController _controller = TextEditingController();
//   final String currentUserId =
//       FirebaseAuth.instance.currentUser!.uid;

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(
//       body: Column(
//         children: [
//           StreamBuilder(
//             stream:
//                 FirebaseFirestore.instance
//                     .collection('Chats')
//                     .where(
//                       'receiverId',
//                       isEqualTo: FirebaseAuth.instance.currentUser!.uid,
//                     )
//                     .snapshots(),
//             builder: (context, snapshot) {
//               if (!snapshot.hasData) return CircularProgressIndicator();

//               final chats = snapshot.data!.docs;

//               return ListView.builder(
//                 shrinkWrap: true,
//                 itemCount: chats.length,
//                 itemBuilder: (context, index) {
//                   final chat = chats[index];
//                   return ListTile(
//                     title: Text(chat['name'] ?? 'Unknown'),
//                     subtitle: Text(chat['lastMessage'] ?? ''),
                    
//                   );
//                 },
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AdminChatScreen extends StatefulWidget {
  const AdminChatScreen({super.key});

  @override
  _AdminChatScreenState createState() => _AdminChatScreenState();
}

class _AdminChatScreenState extends State<AdminChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser!.uid;

  String? selectedUserId;
  String? selectedUserName;

  String getChatId(String id1, String id2) {
  return id1.compareTo(id2) < 0 ? '$id1\_$id2' : '$id2\_$id1';
}


  void sendMessage() async {
    if (_controller.text.trim().isEmpty || selectedUserId == null) return;

    final chatId = getChatId(currentUserId, selectedUserId!);

    try {
      // Add message
      await FirebaseFirestore.instance
          .collection('Chats')
          .doc(chatId)
          .collection('messages')
          .add({
        'senderId': currentUserId,
        'text': _controller.text.trim(),
        'timestamp': DateTime.now(),
        'isSeen': true
      });

      // Update chat preview
      await FirebaseFirestore.instance.collection('Chats').doc(chatId).set({
        'lastMessage': _controller.text.trim(),
        'senderId': selectedUserId,
        'receiverId': currentUserId,
        'name': selectedUserName ?? 'User',
        
      }, SetOptions(merge: true));

      _controller.clear();
    } catch (e) {
      print('Error sending message: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[500],
        title: const Text("Admin Chat Panel", style: TextStyle(color: Color.fromRGBO(27, 94, 31, 0.749), fontWeight: FontWeight.bold),),

      ),
      body: Row(
        children: [
          
          /// LEFT SIDE — Chat User List
          Expanded(
            flex: 2,
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('Chats')
                  .where('receiverId', isEqualTo: currentUserId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return CircularProgressIndicator();
                final chats = snapshot.data!.docs;

                return Container(
                  color: Colors.grey[300],
                  child: ListView.builder(
                    itemCount: chats.length,
                    itemBuilder: (context, index) {
                      final chat = chats[index];
                      return Card(
                        elevation: 3,
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Icon(Icons.message, color: Colors.black,),
                          ),
                          title: Text(chat['name'] ?? 'Unknown', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
                          subtitle: Text(chat['lastMessage'] ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          ),
                          onTap: () {
                            setState(() {
                              selectedUserId = chat['senderId'];
                              selectedUserName = chat['name'];
                            });
                          },
                          selected: selectedUserId == chat['senderId'],
                          selectedTileColor: Colors.grey[200],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          /// RIGHT SIDE — Chat Messages with Selected User
          Expanded(
            flex: 5,
            child: selectedUserId == null
                ? const Center(child: Text("Select a user to view chat"))
                : Column(
                    children: [
                      Expanded(
                        child: StreamBuilder<QuerySnapshot>(
                          stream: FirebaseFirestore.instance
                              .collection('Chats')
                              .doc(getChatId(currentUserId, selectedUserId!))
                              .collection('messages')
                              .orderBy('timestamp')
                              .snapshots(),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData) {
                              return const Center(child: CircularProgressIndicator());
                            }

                            final messages = snapshot.data!.docs;

                            return ListView.builder(
                              itemCount: messages.length,
                              itemBuilder: (context, index) {
                                final msg = messages[index];
                                final isAdminSender =
                                    msg['senderId'] == currentUserId;

                                return Align(
                                  alignment: isAdminSender
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 4, horizontal: 8),
                                    decoration: BoxDecoration(
                                      color: isAdminSender
                                          ? Colors.blue[200]
                                          : Colors.grey[300],
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(msg['text']),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),

                      // Text field to send message
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                decoration: const InputDecoration(
                                  hintText: "Type a message",
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green
                              ),
                              onPressed: sendMessage,
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: const Text("Send", style: TextStyle(color: Colors.white, fontSize: 18,),),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
