import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:taba_admin_panel/Constants/colors.dart';
import 'package:taba_admin_panel/Constants/text.dart';
import 'package:http/http.dart' as http;
import 'package:taba_admin_panel/Constants/utils.dart';
import 'package:taba_admin_panel/State/add_item_state.dart';
import 'package:taba_admin_panel/State/admin_state.dart';
import 'package:taba_admin_panel/models/addItem_model.dart';

class AddMenuScreen extends StatefulWidget {
  const AddMenuScreen({super.key});

  @override
  State<AddMenuScreen> createState() => _AddMenuScreenState();
}

class _AddMenuScreenState extends State<AddMenuScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void initState() {
    Provider.of<AuthState>(context, listen: false).fetchAdmin();
    super.initState();
  }

  Uint8List? imageUrl;

  String itemUrl = '';

  Future<void> pickImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (kIsWeb) {
      imageUrl = await pickedImage!.readAsBytes();
    }
    setState(() {});
  }

  Future<void> uploadItemImage() async {
    try {
   
      final image = await imageUrl;
      if (image == null) {
        throw Exception("No Image Picked");
      }

      // Convert Uint8List to a file-like structure for upload.
      final url = Uri.parse(
        "https://api.cloudinary.com/v1_1/dcuxllwmz/image/upload",
      );

      // Create the request.
      final request = http.MultipartRequest('POST', url);

      // Add fields for Cloudinary.
      request.fields['upload_preset'] = 'food-fyp';

      // Add the image as a file.
      request.files.add(
        http.MultipartFile.fromBytes('file', image, filename: 'image.png'),
      );

      // Send the request.
      final response = await request.send();

      if (response.statusCode == 200) {
        final responseString = await response.stream.bytesToString();
        final jsonMap = json.decode(responseString);

        setState(() {
          itemUrl = jsonMap['secure_url'];
        });
        print("Image uploaded successfully: $itemUrl");
      } else {
        print("Failed to upload Image: ${response.statusCode}");
      }
    } catch (e) {
      print("Error uploading Image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AddItemState>(context, listen: false);
    // final admin = Provider.of<AuthState>(context, listen: false);
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, title: Text('Add Menu')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.03),
              Center(
                child: GestureDetector(
                  onTap: pickImage,
                  child: Container(
                    height: size.height * 0.2,
                    width: size.width * 0.25,
                    decoration: BoxDecoration(
                      color: AppConstants.greyColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black, width: 1),
                    ),
                    child:
                        imageUrl != null
                            ? Image.memory(imageUrl!, fit: BoxFit.cover,)
                            : Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.camera_alt_outlined, size: 35),
                                  SizedBox(height: size.height * 0.01),
                                  Text(
                                    'Pick Image',
                                    style: AppTexts.mediumTextBlack,
                                    
                                  ),
                                ],
                              ),
                            ),
                  ),
                ),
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
                    SizedBox(height: size.height * 0.02),
                  ],
                ),
              ),
              //
              Center(
                child: SizedBox(
                  height: size.height * 0.07,
                  width: size.width * 0.6,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppConstants.btn2color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed:
                        state.isLoading
                            ? () {}
                            : () async {
                              if (nameController.text.isEmpty ||
                                  priceController.text.isEmpty ||
                                  categoryController.text.isEmpty ||
                                  descriptionController.text.isEmpty ||
                                  imageUrl == null) {
                                Utils.customSnackBar(
                                  context,
                                  'Please fill all the fields',
                                  backgroundColor: AppConstants.errorColor,
                                );
                                return;
                              }
                              final String resId =
                                  FirebaseAuth.instance.currentUser!.uid;
                              // final String restaurantName = admin.admin!.name;
                              if (imageUrl != null) {
                                await uploadItemImage();
                              }

                              AddItemModel addItem = AddItemModel(
                                id: '',
                                restaurantId: resId,
                                name: nameController.text,
                                // restaurantName: restaurantName,
                                image: itemUrl,
                                description: descriptionController.text,
                                price: priceController.text,
                                category: categoryController.text,
                                isAvailable: true,
                                createdAt: DateTime.now(),
                              );

                              try {
                                await state.addFoodItem(addItem);
                                Utils.customSnackBar(
                                  context,
                                  'Item Added Successfully',
                                  backgroundColor: AppConstants.successColor,
                                );
                                Navigator.pop(context);
                              } catch (e) {
                                Utils.customSnackBar(
                                  context,
                                  'Error Adding Item $e',
                                  backgroundColor: AppConstants.errorColor,
                                );
                              }
                            },
                    child:
                        state.isLoading
                            ? Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                            : Text(
                              'Add Menu Item',
                              style: AppTexts.elevatedButtonWhite,
                            ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
