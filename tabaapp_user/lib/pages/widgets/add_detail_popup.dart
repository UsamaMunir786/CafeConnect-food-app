import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:provider/provider.dart';
import 'package:tabaapp/Constants/Utils.dart';
import 'package:tabaapp/Constants/constants.dart';
import 'package:tabaapp/Constants/text.dart';
import 'package:tabaapp/State/admin_state.dart';
import 'package:tabaapp/State/foodItem_state.dart';
import 'package:tabaapp/model/order_model.dart';
import 'package:tabaapp/pages/dashboard.dart';
import 'package:tabaapp/pages/detail_page.dart';
import 'package:tabaapp/pages/home_page.dart';
import 'package:tabaapp/services/send_notification_service.dart';
import 'package:tabaapp/services/stripe_service.dart';

class AddDeliveryPopUp extends StatefulWidget {
  final String name;
  final String image;
  final String price;
  final int quantity;
  final int totalPrice;
  final String restaurantId;
  const AddDeliveryPopUp({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.totalPrice,
    required this.restaurantId,
  });
  @override
  State<AddDeliveryPopUp> createState() => _AddDeliveryPopUpState();
}

class _AddDeliveryPopUpState extends State<AddDeliveryPopUp> {
  TextEditingController departmentController = TextEditingController();
  TextEditingController floorNoController = TextEditingController();
  
//  User? user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    Provider.of<AdminState>(context, listen: false).fetchCurrentUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print('Quantity: ${widget.quantity}');
    print('Total Price: ${widget.totalPrice}');
    final isLoading = Provider.of<AddItemState>(context).isLoading;
    final state = Provider.of<AddItemState>(context, listen: false);
    final userState = Provider.of<AdminState>(context, listen: false);
    Size size = MediaQuery.of(context).size;
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      title: Text('Add Delivery Details', style: AppTexts.headingsBlack),
      actions: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: size.height * 0.02),
            Text('Department', style: AppTexts.bodyBlack),
            SizedBox(height: size.height * 0.01),
            TextField(
              controller: departmentController,
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Enter your Department Name',
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppConstants.primaryColor,
                    width: 1.5,
                  ),
                ),
              ),
            ),
            SizedBox(height: size.height * 0.02),
            Text('Room No.', style: AppTexts.bodyBlack),
            SizedBox(height: size.height * 0.01),
            TextField(
              controller: floorNoController,
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Enter your Room No.',
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppConstants.primaryColor,
                    width: 1.5,
                  ),
                ),
              ),
            ),

            SizedBox(height: size.height * 0.05),
            SizedBox(
              width: size.width * 4,
              height: size.height * .07,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.btn2color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed:
                    isLoading
                        ? null
                        : () async {
                          if (departmentController.text.isEmpty ||
                              floorNoController.text.isEmpty) {
                            Utils.customSnackBar(
                              context,
                              'Please add details',
                              backgroundColor: Colors.red.shade400,
                            );
                            return;
                          }

                          final String userId =
                              FirebaseAuth.instance.currentUser!.uid;

                          OrderModel newOrder = OrderModel(
                            orderId: '',
                            customerId: userId,
                            resId: widget.restaurantId,
                            itemName: widget.name,
                            itemImage: widget.image,
                            itemPrice: widget.price,
                            quantity: widget.quantity.toString(),
                            total: widget.totalPrice.toString(),
                            customerName: userState.currentUser!.name,
                            status: 'pending',
                            customerDepartment: departmentController.text,
                            officeNo: floorNoController.text,
                            expectDeliveryTime: '',
                            createdAt: DateTime.now(),
                          );
                         
                    // for user side notification add in firebase

                          // await FirebaseFirestore.instance
                          //     .collection('notification')
                          //     .doc(userId)
                          //     .collection('notification')
                          //     .doc()
                          //     .set({
                          //       'title':
                          //           'Order successfuly Placed ${widget.name}',
                          //       'isSeen': false,
                          //       'createdAt': DateTime.now(),
                                
                          //     });

                    // add data

                          StripeService.instance.makePayment(widget.totalPrice);
                            


                          await state.addOrder(newOrder);
                          Navigator.pop(context);
                       
                       //notification send
                          await SendNotificationService.sendNotificationUsingApi(
                            token:
                                "cgmXEtRIS5WfzGOcKS3CDz:APA91bGABW5MMYaRxJ-0mmmrzG44iXNyYwQfPTwq03fbVd0eu9X76qGyh9Xd9595kPfeVcgIW4HHJBUNvsUEzRqx9LDVbABV-Ohw86o5qR-f7prBdD42s9g",
                            title: userState.currentUser!.name,
                            body: "order placed successfully",
                            data: {"screen": "notification"},
                          );
                        },

                child:
                    isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : InkWell(
                          onTap: () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (context) => DetailePage(),
                            //   ),
                            // );
                          },
                          child: Text(
                            'Place Order',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
