import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  var no = 0.obs;
  User? user = FirebaseAuth.instance.currentUser;
  @override
  void onInit() {
    super.onInit();
    fetchNotificationCount();
  }

  void fetchNotificationCount() {
    FirebaseFirestore.instance
        .collection('Chats')
        .doc(user!.uid)
        .collection('message')
        .where('isSeen', isEqualTo: false)
        .snapshots()
        .listen((QuerySnapshot QuerySnapshot) {
          print('listian triggered');
          no.value = QuerySnapshot.docs.length;
          print('chats count length. ${no.value}');
        });

    update();
  }
}
