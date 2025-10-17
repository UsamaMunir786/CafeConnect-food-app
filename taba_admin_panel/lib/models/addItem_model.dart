import 'package:cloud_firestore/cloud_firestore.dart';

class AddItemModel {
  final String id;
  final String restaurantId;
  final String name;
  final String image;
  final String description;
  final String price;
  final String category;
  final bool isAvailable;
  DateTime? createdAt;

  AddItemModel({
    required this.id,
    required this.restaurantId,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
    required this.category,
    required this.isAvailable,
    this.createdAt,
  });

  factory AddItemModel.fromJson(Map<String, dynamic> json) {
    return AddItemModel(
      id: json['id'],
      restaurantId: json['restaurantId'],
      name: json['name'],
      image: json['image'],
      description: json['description'],
      price: json['price'],
      category: json['category'],
      isAvailable: json['isAvailable'],
      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'restaurantId': restaurantId,
      'name': name,
      'image': image,
      'description': description,
      'price': price,
      'category': category,
      'isAvailable': isAvailable,
      'createdAt': createdAt,
    };
  }
}
