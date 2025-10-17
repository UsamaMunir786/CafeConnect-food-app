import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String orderId;
  final String customerId;
  final String resId;
  final String itemName;
  final String itemImage;
  final String itemPrice;
  final String quantity;
  final String total;
  final String customerName;
  final String status;
  final String customerDepartment;
  final String officeNo;
  final String expectDeliveryTime;
  DateTime? createdAt;

  OrderModel({
    required this.orderId,
    required this.customerId,
    required this.resId,
    required this.itemName,
    required this.itemImage,
    required this.itemPrice,
    required this.quantity,
    required this.total,
    required this.customerName,
    required this.status,
    required this.customerDepartment,
    required this.officeNo,
    required this.expectDeliveryTime,
    this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId'],
      customerId: json['customerId'],
      resId: json['resId'],
      itemName: json['itemName'],
      itemImage: json['itemImage'],
      itemPrice: json['itemPrice'],
      quantity: json['quantity'],
      total: json['total'],
      customerName: json['customerName'],
      status: json['status'],
      customerDepartment: json['customerDepartment'],
      officeNo: json['officeNo'],
      expectDeliveryTime: json['expectDeliveryTime'],
      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'customerId': customerId,
      'resId': resId,
      'itemName': itemName,
      'itemImage': itemImage,
      'itemPrice': itemPrice,
      'quantity': quantity,
      'total': total,
      'customerName': customerName,
      'status': status,
      'customerDepartment': customerDepartment,
      'officeNo': officeNo,
      'expectDeliveryTime': expectDeliveryTime,
      'createdAt': createdAt,
    };
  }
}
