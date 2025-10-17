import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tabaapp/model/addItem_model.dart';
import 'package:tabaapp/model/order_model.dart';

class AddItemState extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<AddItemModel> _addItemList = [];
  List<AddItemModel> get addItemList => _addItemList;

  List<String> _categories = [];
  List<String> get categories => _categories;

  String _selectedCategory = 'All';
  List<AddItemModel> _filteredItems = [];

  String get selectedCategory => _selectedCategory;
  List<AddItemModel> get filteredItems => _filteredItems;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<OrderModel> _orderItem = [];
  List<OrderModel> get orderItem => _orderItem;

  List<OrderModel> _completedOrder = [];
  List<OrderModel> get completedOrder => _completedOrder;

  Future<void> fetchMenuItems(String restaurantId) async {
    _isLoading = true;
    notifyListeners();
    try {
      QuerySnapshot snapshot =
          await _firestore
              .collection('MenuItems')
              .where('restaurantId', isEqualTo: restaurantId)
              .get();
      _addItemList =
          snapshot.docs
              .map(
                (doc) =>
                    AddItemModel.fromJson(doc.data() as Map<String, dynamic>),
              )
              .toList();
      // Extract unique categories
      _categories = _addItemList.map((item) => item.category).toSet().toList();
      _categories.insert(0, 'All'); // Add 'All' at the beginning
      _selectedCategory = 'All';
      _filteredItems = List.from(_addItemList); // initially show all
      print("Unique Categories: $_categories");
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

  void filterByCategory(String category) {
    _selectedCategory = category;
    if (category == 'All') {
      _filteredItems = List.from(_addItemList);
    } else {
      _filteredItems =
          _addItemList.where((item) => item.category == category).toList();
    }
    notifyListeners();
  }

  void searchItems(String query) {
    if (query.isEmpty) {
      filterByCategory(_selectedCategory); 
    } else {
      _filteredItems =
          _addItemList.where((item) {
            final nameLower = item.name.toLowerCase();
            final searchLower = query.toLowerCase();
            return nameLower.contains(searchLower);
          }).toList();
      notifyListeners();
    }
  }

  Future<void> addOrder(OrderModel order) async {
    _isLoading = true;
    notifyListeners();
    try {
      DocumentReference docRef = await _firestore
          .collection('orders')
          .add(order.toJson());

      await docRef.update({'orderId': docRef.id});
      notifyListeners();
    } catch (e) {
      print('Error adding order: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchOrdersOfCurrentUser() async {
    _isLoading = true;
    notifyListeners();
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;

      QuerySnapshot snapshot =
          await _firestore
              .collection('orders')
              .where('customerId', isEqualTo: userId)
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

  Future<void> fetchCompletedOrders() async {
    _isLoading = true;
    notifyListeners();
    try {
      String userId = FirebaseAuth.instance.currentUser!.uid;

      QuerySnapshot snapshot =
          await _firestore
              .collection('orders')
              .where('customerId', isEqualTo: userId).where('status', isEqualTo: 'Delivered')
              .get();

      _completedOrder =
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
