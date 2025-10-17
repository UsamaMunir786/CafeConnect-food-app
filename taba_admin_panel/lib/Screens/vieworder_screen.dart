// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:taba_admin_panel/Constants/colors.dart';
// import 'package:taba_admin_panel/Constants/text.dart';

// class ViewOrderDetail extends StatefulWidget {
//   final String itemName;
//   final String price;
//   final String quantity;
//   final String image;
//   final String floorName;
//   final String department;
//   final String cusName;
//   final String date;
//   final String status;
//   final String id;

//   const ViewOrderDetail({
//     super.key,
//     required this.itemName,
//     required this.price,
//     required this.quantity,
//     required this.image,
//     required this.id,
//     required this.floorName,
//     required this.department,
//     required this.cusName,
//     required this.date,
//     required this.status,
//   });

//   @override
//   State<ViewOrderDetail> createState() => _ViewMenuItemScreenState();
// }

// class _ViewMenuItemScreenState extends State<ViewOrderDetail> {
//   TextEditingController itemNameController = TextEditingController();
//   TextEditingController priceController = TextEditingController();
//   TextEditingController quantityController = TextEditingController();
//   TextEditingController floorNameController = TextEditingController();
//   TextEditingController depController = TextEditingController();
//   TextEditingController cusNameController = TextEditingController();

//   String? foodImage;
//   String? selectedCategory;

//   List<String> categories = ['OnTheWay', 'Delivered',];

//   @override
//   void initState() {
//     super.initState();

//     itemNameController.text = widget.itemName;
//     priceController.text = widget.price;
//     quantityController.text = widget.quantity;
//     floorNameController.text = widget.floorName;
//     depController.text = widget.department;
//     cusNameController.text = widget.cusName;
//     foodImage = widget.image;

    
//     if (!categories.contains(widget.status)) {
//       categories.insert(0, widget.status);
//     }
//     selectedCategory = widget.status;
//   }

//   void updateStatusInFirestore(String newStatus) async {
//     await FirebaseFirestore.instance
//         .collection('orders')
//         .doc(widget.id)
//         .update({'status': newStatus});

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Status updated to "$newStatus"')),
//     );
//   }

//   void updateMenuItem() async {
//     await FirebaseFirestore.instance.collection('MenuItems').doc(widget.id).update({
     
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Item Updated Successfully!')),
//     );

//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(backgroundColor: Colors.white, title: Text('')),
//       body: Center(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(height: size.height * 0.03),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Text('Order Received: ${widget.date}', style: AppTexts.headingsBlack),
//                   Row(
//                     children: [
//                       Text('Status:', style: AppTexts.headingsBlack),
//                       SizedBox(width: 10),
//                       DropdownButton<String>(
//                         value: selectedCategory,
//                         icon: Icon(Icons.arrow_drop_down, color: Colors.black, size: 24),
//                         style: TextStyle(color: Colors.black, fontSize: 16),
//                         dropdownColor: Colors.white,
//                         underline: Container(height: 1, color: Colors.black),
//                         items: categories.map((String category) {
//                           return DropdownMenuItem<String>(
//                             value: category,
//                             child: Text(category),
//                           );
//                         }).toList(),
//                         onChanged: (String? newValue) {
//                           if (newValue != null) {
//                             setState(() {
//                               selectedCategory = newValue;
//                             });
//                             updateStatusInFirestore(newValue);
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               SizedBox(height: size.height * 0.05),
//               Center(
//                 child: Container(
//                   height: size.height * 0.2,
//                   width: size.width * 0.25,
//                   decoration: BoxDecoration(
//                     color: AppConstants.greyColor,
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(color: Colors.black, width: 1),
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(9.5),
//                     child: Image.network(foodImage!, fit: BoxFit.cover),
//                   ),
//                 ),
//               ),
//               SizedBox(height: size.height * 0.03),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
                    
//                     _buildLabel('Item Name', itemNameController, TextInputType.text),
//                     _buildLabel('Item Price', priceController, TextInputType.number),
//                     _buildLabel('Item Quantity', quantityController, TextInputType.text),
//                     _buildLabel('Room', floorNameController, TextInputType.number),
//                     _buildLabel('Department Name', depController, TextInputType.text),
//                     _buildLabel('Customer Name', cusNameController, TextInputType.text),
//                     SizedBox(height: size.height * 0.05),
//                     // Center(
//                     //   child: SizedBox(
//                     //     width: size.width * 0.10,
//                     //     height: size.height * 0.07,
//                     //     child: ElevatedButton(
//                     //       style: ElevatedButton.styleFrom(
//                     //         backgroundColor: AppConstants.btn2color,
//                     //         shape: RoundedRectangleBorder(
//                     //           borderRadius: BorderRadius.circular(10),
//                     //         ),
//                     //       ),
//                     //       onPressed: updateMenuItem,
//                     //       child: Text('UpDate', style: AppTexts.elevatedButtonWhite),
//                     //     ),
//                     //   ),
//                     // ),
//                     SizedBox(height: size.height * 0.02),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
        
//       ),
     
// );

//   }

//   Widget _buildLabel(String label, TextEditingController controller, TextInputType inputType) {
//     Size size = MediaQuery.of(context).size;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: AppTexts.mediumTextBlack),
//         SizedBox(height: size.height * 0.01),
//         TextField(
//           controller: controller,
//           keyboardType: inputType,
//           cursorColor: Colors.black,
//           decoration: InputDecoration(
//             hintText: 'Enter $label',
//             hintStyle: TextStyle(color: Colors.grey),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: const BorderSide(color: Colors.black),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: const BorderSide(color: Colors.black),
//             ),
//           ),
//         ),
//         SizedBox(height: size.height * 0.02),
//       ],
//     );
//   }
// }
import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:taba_admin_panel/Constants/colors.dart';
import 'package:taba_admin_panel/Constants/text.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:taba_admin_panel/State/admin_state.dart';

class ViewOrderDetail extends StatefulWidget {
  final String itemName;
  final String price;
  final String quantity;
  final String image;
  final String floorName;
  final String department;
  final String cusName;
  final String date;
  final String status;
  final String id;

  const ViewOrderDetail({
    super.key,
    required this.itemName,
    required this.price,
    required this.quantity,
    required this.image,
    required this.id,
    required this.floorName,
    required this.department,
    required this.cusName,
    required this.date,
    required this.status,
  });

  @override
  State<ViewOrderDetail> createState() => _ViewOrderDetailState();
}

class _ViewOrderDetailState extends State<ViewOrderDetail> {
  TextEditingController itemNameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController floorNameController = TextEditingController();
  TextEditingController depController = TextEditingController();
  TextEditingController cusNameController = TextEditingController();

  TextEditingController messageController = TextEditingController();

  String? foodImage;
  String? selectedCategory;
  bool isUpdating = false;

  List<String> categories = ['OnTheWay', 'Delivered'];

  @override
  void initState() {
    super.initState();

    itemNameController.text = widget.itemName;
    priceController.text = widget.price;
    quantityController.text = widget.quantity;
    floorNameController.text = widget.floorName;
    depController.text = widget.department;
    cusNameController.text = widget.cusName;
    foodImage = widget.image;

    if (!categories.contains(widget.status)) {
      categories.insert(0, widget.status);
    }
    selectedCategory = widget.status;
  }

  // ✅ Send FCM notification

Future<void> sendNotificationToUser(String userId,  String username, String message) async {
  
  try {
    final userDoc = await FirebaseFirestore.instance.collection('Users').doc(userId).get();
    final userData = userDoc.data();

    if (userData == null || !userData.containsKey('fcmToken')) {
      print(' FCM token not found for user: $userId');
      return;
    }

    final userToken = userData['fcmToken'];
    print('User FCM Token: $userToken');

    //  Load JSON from asset using rootBundle
    final jsonString = await rootBundle.loadString('assets/firebase-service-account.json');
    final serviceAccount = ServiceAccountCredentials.fromJson(jsonString);
    final scopes = ['https://www.googleapis.com/auth/firebase.messaging'];

    final authClient = await clientViaServiceAccount(serviceAccount, scopes);
    final accessToken = authClient.credentials.accessToken.data;

    print(' Access Token: $accessToken');

    final response = await http.post(
      Uri.parse('https://fcm.googleapis.com/v1/projects/foodapp-b01bf/messages:send'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
      body: jsonEncode({
        "message": {
          "token": userToken,
          "notification": {
            "title": username,
            "body": message,
          },
          "data": {
            "click_action": "FLUTTER_NOTIFICATION_CLICK"
          }
        }
      }),
    );
    //  Store notification in Firestore
    await FirebaseFirestore.instance
        .collection('notification')
        .doc(userId)
        .collection('notification')
        .add({
      'title': username,
      'body': message,
      'isSeen': false,
      'timestamp': DateTime.now(),
    });

    print('📨 FCM Response Status: ${response.statusCode}');
    print('📦 FCM Response Body: ${response.body}');
  } catch (e, stack) {
    print('Exception sending FCM: $e');
    print(stack);
  }
}




  // Update status + send notification
  Future<void> updateStatusInFirestore(String newStatus) async {

  try {
    setState(() {
      isUpdating = true;
    });

    await FirebaseFirestore.instance.collection('orders').doc(widget.id).update({
      'status': newStatus,
    });

    final orderDoc = await FirebaseFirestore.instance.collection('orders').doc(widget.id).get();
    final orderData = orderDoc.data();

    if (orderData == null || !orderData.containsKey('customerId')) {
      print(' userId not found in order document: ${orderDoc.id}');
      return;
    }

    final userId = orderData['customerId'];
    print(' userId found: $userId');
    
    // final adminState = Provider.of<AuthState>(context, listen: false);
    // final adminName = adminState.admin!.name;

    await sendNotificationToUser(
      userId,
      widget.cusName, 
      'Your order is "$newStatus"', 
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Status updated and user notified')),
    );
  } catch (e) {
    print(' Error updating status or sending notification: $e');
  } finally {
    setState(() {
      isUpdating = false;
    });
  }
}

  //show pop

  void _showMessageDialog(String userId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Send Notification to User"),
        
        content: SizedBox(
          width: 120,
          child: TextField(
            controller: messageController,
            maxLines: 3,
            
            decoration: const InputDecoration(
              hintText: "Enter message here...",
              border: OutlineInputBorder(),
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: EdgeInsets.all(10)
            ),
            onPressed: () {
              messageController.clear();
              Navigator.pop(context);
            },
            child: const Text("Cancel", style: TextStyle(color: Colors.white),),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: EdgeInsets.all(10)
            ),
            onPressed: () async {
              final msg = messageController.text.trim();
              
              if (msg.isNotEmpty) {
                
                final orderDoc = await FirebaseFirestore.instance.collection('orders').doc(widget.id).get();
                final userId = orderDoc.data()?['customerId'];
                
                // final adminState = Provider.of<AuthState>(context, listen: false);
                // final adminName = adminState.admin!.name;
                
                if (userId != null) {
                  await sendNotificationToUser(userId, widget.cusName, msg);
                  messageController.clear();
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Notification sent")));
                }
              }
            },
            child: const Text("Send", style: TextStyle(color: Colors.white),),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    
    final adminState = Provider.of<AuthState>(context, listen: false);
    final adminName = adminState.admin!.name;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, title: const Text('')),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showMessageDialog(widget.id),
        backgroundColor: Colors.blue,
        icon: Icon(Icons.notification_important, color: Colors.white),
        label: Text('Notify', style: TextStyle(color: Colors.white, fontSize: 18),),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('Order Received: ${widget.date}', style: AppTexts.headingsBlack),
                  Row(
                    children: [
                      Text('Status:', style: AppTexts.headingsBlack),
                      const SizedBox(width: 10),
                      DropdownButton<String>(
                        value: selectedCategory,
                        icon: const Icon(Icons.arrow_drop_down, color: Colors.black, size: 24),
                        style: const TextStyle(color: Colors.black, fontSize: 16),
                        dropdownColor: Colors.white,
                        underline: Container(height: 1, color: Colors.black),
                        items: categories.map((String category) {
                          return DropdownMenuItem<String>(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: isUpdating
                            ? null
                            : (String? newValue) async {
                                if (newValue != null) {
                                  setState(() {
                                    selectedCategory = newValue;
                                  });
                                  await updateStatusInFirestore(newValue);
                                }
                              },
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.05),
              Center(
                child: Container(
                  height: size.height * 0.2,
                  width: size.width * 0.25,
                  decoration: BoxDecoration(
                    color: AppConstants.greyColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black, width: 1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(9.5),
                    child: Image.network(foodImage!, fit: BoxFit.cover),
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.03),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel('Item Name', itemNameController, TextInputType.text),
                    _buildLabel('Item Price', priceController, TextInputType.number),
                    _buildLabel('Item Quantity', quantityController, TextInputType.text),
                    _buildLabel('Room', floorNameController, TextInputType.number),
                    _buildLabel('Department Name', depController, TextInputType.text),
                    _buildLabel('Customer Name', cusNameController, TextInputType.text),
                    SizedBox(height: size.height * 0.05),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String label, TextEditingController controller, TextInputType inputType) {
    Size size = MediaQuery.of(context).size;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTexts.mediumTextBlack),
        SizedBox(height: size.height * 0.01),
        TextField(
          controller: controller,
          keyboardType: inputType,
          cursorColor: Colors.black,
          decoration: InputDecoration(
            hintText: 'Enter $label',
            hintStyle: const TextStyle(color: Colors.grey),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.black),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.black),
            ),
          ),
        ),
        SizedBox(height: size.height * 0.02),
      ],
    );
  }
}

