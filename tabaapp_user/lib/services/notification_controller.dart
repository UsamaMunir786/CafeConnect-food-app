import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  User? user = FirebaseAuth.instance.currentUser;
  var notifications = 0.obs;

  @override
  void onInit() {
    fetchNotificationCount();
    super.onInit();
  }

  void fetchNotificationCount() {
    FirebaseFirestore.instance
        .collection('notification')
        .doc(user!.uid)
        .collection('notification')
        .where('isSeen', isEqualTo: false)
        .snapshots()
        .listen((QuerySnapshot QuerySnapshot) {
          print('listen trigreed');
          notifications.value = QuerySnapshot.docs.length;
          print('Notification count length => ${notifications.value}');
        });
        
        update();
  }
}
