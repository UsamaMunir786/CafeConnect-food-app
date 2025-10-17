import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tabaapp/model/admin_model.dart';
import 'package:tabaapp/model/user_model.dart';

class AdminState extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  List<AdminModel> _adminsList = [];
  List<AdminModel> get admins => _adminsList;

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  User? _user;
  User? get user => _user;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchAdmin() async {
    _isLoading = true;
    notifyListeners();
    try {
      QuerySnapshot snapshot = await _firestore.collection('Admin').get();

      _adminsList =
          snapshot.docs
              .map(
                (doc) =>
                    AdminModel.fromJson(doc.data() as Map<String, dynamic>),
              )
              .toList();

      notifyListeners();
    } catch (e) {
      print('Error fetching admin: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCurrentUser() async {
    String userId = FirebaseAuth.instance.currentUser!.uid;
    try {
      DocumentSnapshot snapshot =
          await _firestore.collection('Users').doc(userId).get();
      _currentUser = UserModel.fromJson(
        snapshot.data() as Map<String, dynamic>,
      );
    } catch (e) {
      print('Error fetching Current User: $e');
    }
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    _user = null;
    notifyListeners();
  }

  Future<String?> sendPasswordResetLink(String email) async {
  if (email.trim().isEmpty || !email.contains('@')) {
    return 'Please enter a valid email address';
  }

  try {
    await _auth.sendPasswordResetEmail(email: email.trim());
    return null; 
  } catch (e) {
    print('Error sending reset email: $e');
    return e.toString(); 
  }
}

}
