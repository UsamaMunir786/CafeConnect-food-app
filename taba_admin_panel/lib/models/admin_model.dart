import 'package:cloud_firestore/cloud_firestore.dart';

class AdminModel {
  final String id;
  final String name;
  final String email;
  final String role;
  final String status;
  DateTime? lastLogin;
  DateTime? createdAt;
  AdminModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.status,
    this.lastLogin,
    this.createdAt,
  });
  factory AdminModel.fromJson(Map<String, dynamic> json) {
    return AdminModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      status: json['status'],
      role: json['role'],
      lastLogin: (json['lastLogin'] as Timestamp).toDate(),
      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'status': status,
      'role': role,
      'lastLogin': lastLogin,
      'createdAt': createdAt,
    };
  }
}
