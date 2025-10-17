import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:taba_admin_panel/models/admin_model.dart';

class AuthState extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _user;
  User? get user => _user;

  AdminModel? _admin;
  AdminModel? get admin => _admin;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> registerUser({
    required String username,
    required String email,
    required String password,
    required String role,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      _user = userCredential.user;
      String userId = userCredential.user!.uid;
      // String adminId = await _generateUniqueAdminId();
      AdminModel newUser = AdminModel(
        id: userId,
        name: username,
        email: email,
        role: role,
        lastLogin: DateTime.now(),
        createdAt: DateTime.now(),
        status: 'Active',
      );
      await _firestore.collection('Admin').doc(userId).set(newUser.toJson());

      _admin = newUser;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? "An unknown error occurred");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loginAdmin({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      _user = userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw Exception(_getErrorMessage(e.code));
      
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchAdmin() async {
    String userId = FirebaseAuth.instance.currentUser!.uid;
    try {
      DocumentSnapshot snapshot =
          await _firestore.collection('Admin').doc(userId).get();
      _admin = AdminModel.fromJson(snapshot.data() as Map<String, dynamic>);
    } catch (e) {
      print('Error fetching admin: $e');
    }
  }

  Future<void> logoutAdmin() async {
    await _auth.signOut();
    _user = null;
    notifyListeners();
  }

  String _getErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'The user account has been disabled.';
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'This email is already in use.';
      case 'weak-password':
        return 'The password is too weak.';
      default:
        return 'An unknown error occurred.';
    }
  }
}
