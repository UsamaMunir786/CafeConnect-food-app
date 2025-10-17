import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:taba_admin_panel/Constants/colors.dart';
import 'package:taba_admin_panel/Constants/text.dart';

class ViewMenuItemScreen extends StatefulWidget {
  final String name;
  final String price;
  final String description;
  final String category;
  final String image;
  final String id;

  const ViewMenuItemScreen({
    super.key,
    required this.name,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.id,
  });

  @override
  State<ViewMenuItemScreen> createState() => _ViewMenuItemScreenState();
}

class _ViewMenuItemScreenState extends State<ViewMenuItemScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  

  String? foodImage;

  @override
  void initState() {
    nameController.text = widget.name;
    priceController.text = widget.price;
    descriptionController.text = widget.description;
    categoryController.text = widget.category;
    
    foodImage = widget.image;
    

    super.initState();
  }

  void deleteMenuItem() async {
    try {
      await FirebaseFirestore.instance
          .collection('MenuItems')
          .doc(widget.id)
          .delete();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Item Deleted Successfully!')));

    
      Navigator.pop(context, true); 
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error deleting item: $e')));
    }
  }

  void updateMenuItem() async {
    
    String updatedName = nameController.text.trim();
    String updatedPrice = priceController.text.trim();
    String updatedCategory = categoryController.text.trim();
    String updatedDescription = descriptionController.text.trim();

    await FirebaseFirestore.instance
        .collection('MenuItems')
        .doc(widget.id)
        .update({
          'name': updatedName,
          'price': updatedPrice,
          'category': updatedCategory,
          'description': updatedDescription,
        });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Item Updated Successfully!')));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    print('ImageUrl : $foodImage');
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(backgroundColor: Colors.white, title: Text('')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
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
                  
                ],
              ),
              //
              SizedBox(height: size.height * 0.03),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Item Name', style: AppTexts.mediumTextBlack),
                    SizedBox(height: size.height * 0.01),
                    TextField(
                      controller: nameController,
                      readOnly: false,
                      cursorColor: Colors.black,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        hintText: 'Enter Item Name',
                        hintStyle: TextStyle(color: Colors.grey),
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
                    Text('Item Price', style: AppTexts.mediumTextBlack),
                    SizedBox(height: size.height * 0.01),
                    TextField(
                      controller: priceController,
                      readOnly: false,
                      keyboardType: TextInputType.number,
                      cursorColor: Colors.black,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(color: Colors.grey),
                        hintText: 'Enter Item Price in Rs.',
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
                    Text('Item Category', style: AppTexts.mediumTextBlack),
                    SizedBox(height: size.height * 0.01),
                    TextField(
                      controller: categoryController,
                      readOnly: false,
                      cursorColor: Colors.black,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(color: Colors.grey),
                        hintText: 'e.g. Burger, Biryani, Pizza etc.',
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
                    Text('Item Description', style: AppTexts.mediumTextBlack),
                    SizedBox(height: size.height * 0.01),
                    TextField(
                      controller: descriptionController,
                      readOnly: false,
                      cursorColor: Colors.black,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintStyle: TextStyle(color: Colors.grey),
                        hintText: 'Enter Item Description',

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
                    SizedBox(height: size.height * 0.05),

                    Center(
                      child: SizedBox(
                        width: size.width * 0.3,
                        height: size.height * 0.07,
                        child: Row(
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppConstants.btn2color,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: () {
                                updateMenuItem();
                              },
                              child: Text(
                                'UpDate',
                                style: AppTexts.elevatedButtonWhite,
                              ),
                            ),
                            SizedBox(width: 50,),
                            ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                      )
                    ),
                    onPressed: () async {
                      bool confirm = await showDialog(
                        context: context,
                        builder:
                            (context) => AlertDialog(
                              title: const Text('Confirm Delete', style: AppTexts.headingsBlack,),
                              content: const Text(
                                'Are you sure you want to delete this item?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed:
                                      () => Navigator.pop(context, false),
                                  child: const Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: SizedBox(child: const Text('Delete')),
                                ),
                              ],
                            ),
                      );

                      if (confirm) {
                        deleteMenuItem();
                      }
                    },
                    
                    child: Text('Delete', style: AppTexts.elevatedButtonWhite),
                  ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
