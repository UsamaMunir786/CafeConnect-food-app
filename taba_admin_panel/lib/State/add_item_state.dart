import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:taba_admin_panel/models/addItem_model.dart';
import 'package:taba_admin_panel/models/order_model.dart';

class AddItemState extends ChangeNotifier {
  // final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AddItemModel? _addItem;
  AddItemModel? get addItem => _addItem;

  List<AddItemModel> _addItemList = [];
  List<AddItemModel> get addItemList => _addItemList;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<OrderModel> _orderItem = [];
  List<OrderModel> get orderItem => _orderItem;
  
  List<OrderModel> _order = [];
  List<OrderModel> get order => _order;

  Future<void> addFoodItem(AddItemModel addItem) async {
    _isLoading = true;
    notifyListeners();

    try {
      DocumentReference docRef = await _firestore
          .collection('MenuItems')
          .add(addItem.toJson());
      await docRef.update({'id': docRef.id});
      notifyListeners();
    } catch (e) {
      print('Error adding food item: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchMenuItems() async {
    _isLoading = true;
    notifyListeners();
    final userId = FirebaseAuth.instance.currentUser!.uid;
    try {
      QuerySnapshot snapshot =
          await _firestore
              .collection('MenuItems')
              .where('restaurantId', isEqualTo: userId)
              .orderBy('createdAt', descending: true)
              .get();
      _addItemList =
          snapshot.docs
              .map(
                (doc) =>
                    AddItemModel.fromJson(doc.data() as Map<String, dynamic>),
              )
              .toList();
      print("Menu Items lenght : ${_addItemList.length}");
      notifyListeners();
    } catch (e) {
      print('Error fetching menu items: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchOrdersOfRestaurant() async {
    _isLoading = true;
    notifyListeners();
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;

      QuerySnapshot snapshot =
          await _firestore
              .collection('orders')
              .where('resId', isEqualTo: userId)
              .orderBy('createdAt', descending: true)
              .get();

      _orderItem =
          snapshot.docs
              .map(
                (doc) =>
                    OrderModel.fromJson(doc.data() as Map<String, dynamic>),
              )
              .toList();

      notifyListeners();
    } catch (e) {
      print('Error fetching orders: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchOrdersofSuperAdmin() async {
    _isLoading = true;
    notifyListeners();
    try {
      QuerySnapshot snapshot =
          await _firestore
              .collection('orders')
              .orderBy('createdAt', descending: true)
              .get();

      _order =
          snapshot.docs
              .map(
                (doc) =>
                    OrderModel.fromJson(doc.data() as Map<String, dynamic>),
              )
              .toList();

      notifyListeners();
    } catch (e) {
      print('Error fetching orders: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
