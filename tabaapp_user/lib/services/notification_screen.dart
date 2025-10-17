import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging_platform_interface/src/remote_message.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  final RemoteMessage? message;

  const NotificationScreen({super.key, this.message});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  User? user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notifications')),

      //  widget.message != null

      // ? Card(
      //   elevation: 3,
      //   child: ListTile(
      //     leading: Icon(Icons.notifications_active),
      //     title: Text(widget.message!.notification!.title.toString()),
      //     subtitle: Text(widget.message!.notification!.body.toString()),
      //     trailing: Text(widget.message!.data['screen'].toString()),
      //   ),
      // ) : Center(
      //   child: Text('Notification not found'),
      // )
      body: StreamBuilder(
        stream:
            FirebaseFirestore.instance
                .collection('notification')
                .doc(user?.uid)
                .collection('notification')
                .orderBy('timestamp', descending: true)
                .snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('error'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CupertinoActivityIndicator());
          }
          if (snapshot.data!.docs.isEmpty) {
            return Center(child: Text('no notification found'));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            
            shrinkWrap: true,
            itemBuilder: (context, index) {
              String docId = snapshot.data!.docs[index].id;
              
              return GestureDetector(
                onTap: () async {
                  print('document id => ${docId}');
                  await FirebaseFirestore.instance
                      .collection('notification')
                      .doc(user!.uid)
                      .collection('notification')
                      .doc(docId)
                      .update({
                        "isSeen": true
                      });
                },
                child: Card(
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Icon(
                        snapshot.data!.docs[index]['isSeen']
                            ? Icons.notifications
                            : Icons.notification_add,
                      ),
                    ),
                    title: Text(snapshot.data!.docs[index]['title']),

                    subtitle: Text(snapshot.data!.docs[index]['body']),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
