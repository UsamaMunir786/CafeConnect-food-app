import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:tabaapp/State/admin_state.dart';

class ChatScreen extends StatefulWidget {
  final String otherUserId; // Admin or Staff UID
  const ChatScreen({required this.otherUserId});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser!.uid;

  String getChatId(String id1, String id2) {
    return id1.compareTo(id2) < 0 ? '$id1\_$id2' : '$id2\_$id1';
  }
  

  @override
  void initState() {
    final user = Provider.of<AdminState>(context, listen: false);
    user.fetchCurrentUser();
    super.initState();
  }

  void sendMessage() async {
    if (_controller.text.trim().isEmpty) return;
    final user = Provider.of<AdminState>(context, listen: false);

    String chatId = getChatId(currentUserId, widget.otherUserId);
    print("Sending message to chatId: $chatId");

    try {
      // await FirebaseFirestore.instance.collection('chats').doc(chatId).collection('messages').add
      await FirebaseFirestore.instance
          .collection('Chats')
          .doc(chatId)
          .collection('messages')
          .add({
            'senderId': currentUserId,
            // 'receiverId': widget.otherUserId,
            'text': _controller.text.trim(),
            'timestamp': DateTime.now(),
          });

      await FirebaseFirestore.instance.collection('Chats').doc(chatId).set({
        'lastMessage': _controller.text,
        'senderId': currentUserId,
        'receiverId': widget.otherUserId,
        'name': user.currentUser!.name,
      }, SetOptions(merge: true));

      print("Message sent successfully");
    } catch (e) {
      print("Error sending message: $e");
    }

    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    String chatId = getChatId(currentUserId, widget.otherUserId);

    return Scaffold(
      appBar: AppBar(title: Text("Chat")),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream:
                  FirebaseFirestore.instance
                      .collection('Chats')
                      .doc(chatId)
                      .collection('messages')
                      .orderBy('timestamp')
                      .snapshots(),
              builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                if (!snapshot.hasData)
                  return Center(child: CircularProgressIndicator());

                final messages = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: messages.length,
                  itemBuilder: (ctx, i) {
                    var msg = messages[i];
                    bool isMe = msg['senderId'] == currentUserId;
                    return Align(
                      alignment:
                          isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isMe ? Colors.green[200] : Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(msg['text']),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(hintText: "Type a message..."),
                  ),
                ),
                IconButton(icon: Icon(Icons.send), onPressed: sendMessage),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
