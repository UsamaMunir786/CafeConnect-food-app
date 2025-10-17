import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taba_admin_panel/Constants/colors.dart';
import 'package:taba_admin_panel/Constants/text.dart';
import 'package:taba_admin_panel/Screens/access_token.dart';
import 'package:taba_admin_panel/Screens/add_menu_screen.dart';
import 'package:taba_admin_panel/Screens/view_menu_item.dart';
import 'package:taba_admin_panel/State/add_item_state.dart';
import 'package:taba_admin_panel/State/admin_state.dart';

class AdminDashBoard extends StatefulWidget {
  const AdminDashBoard({super.key});

  @override
  State<AdminDashBoard> createState() => _AdminDashBoardState();
}

class _AdminDashBoardState extends State<AdminDashBoard> {
  final List<FoodItem> foodItems = [
    FoodItem(
      imageUrl: 'assets/images/burger.jpeg',
      name: 'Burger',
      price: 250,
      isAvailable: true,
    ),
    FoodItem(
      imageUrl: 'assets/images/pizza.jpeg',
      name: 'Pizza',
      price: 1000,
      isAvailable: true,
    ),
    FoodItem(
      imageUrl: 'assets/images/sandwich.jpeg',
      name: 'Sandwich',
      price: 350,
      isAvailable: false,
    ),
    FoodItem(
      imageUrl: 'assets/images/biryani.jpeg',
      name: 'Biryani',
      price: 300,
      isAvailable: true,
    ),
    FoodItem(
      imageUrl: 'assets/images/tea.jpeg',
      name: 'Tea',
      price: 100,
      isAvailable: false,
    ),
  ];

  @override
  void initState() {
    Provider.of<AddItemState>(context, listen: false).fetchMenuItems();
    Provider.of<AuthState>(context, listen: false).fetchAdmin();
    super.initState();
    printAccessToken();
  }

  @override
  Widget build(BuildContext context) {
    print('rESTAURANT ID : ${FirebaseAuth.instance.currentUser!.uid}');
    final state = Provider.of<AuthState>(context);
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        toolbarHeight: 90,
        backgroundColor: Colors.grey.shade300,
        leading: Container(),
        leadingWidth: 0,
        title: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: InkWell(
            onTap: () async{
             await printAccessToken();
            },
            child: Text(
              'Dashboard',
              style: AppTexts.headingsBlack.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 28,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ),
        actions: [
          if (state.admin != null && state.admin!.role == 'Admin')
          Padding(
            padding: const EdgeInsets.only(right: 30),
            child: SizedBox(
              height: size.height * 0.06,
              width: size.width * 0.1,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.btn2color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddMenuScreen()),
                  );
                },
                child: Text('Add Menu', style: AppTexts.elevatedButtonWhite),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Consumer<AddItemState>(
              builder: (context, state, child) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.addItemList.isEmpty) {
                  return const Center(
                    child: Text(
                      'No menu items found',
                      style: AppTexts.headingsBlack,
                    ),
                  );
                }
                return GridView.builder(
                  shrinkWrap: true,
                  itemCount: state.addItemList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.85,
                  ),
                  itemBuilder: (context, index) {
                    final items = state.addItemList[index];
                    // final item = foodItems[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => ViewMenuItemScreen(
                                  name: items.name,
                                  image: items.image,
                                  price: items.price,
                                  description: items.description,
                                  category: items.category, id: items.id,
                                ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          color: Colors.white,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  items.image,
                                  height: size.height * 0.27,
                                  width: size.width * 0.2,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(height: size.height * 0.01),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  top: 5,
                                ),
                                child: Text(
                                  items.name,
                                  style: AppTexts.headingsBlack,
                                ),
                              ),
                              SizedBox(height: size.height * 0.005),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  top: 5,
                                ),
                                child: Text(
                                  'Rs.${items.price}',
                                  style: AppTexts.headingsBlack,
                                ),
                              ),
                              SizedBox(height: size.height * 0.01),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  top: 5,
                                ),
                                child:
                                    items.isAvailable
                                        ? Text(
                                          'Available',
                                          style: AppTexts.mediumTextBlack,
                                        )
                                        : Text(
                                          'Not Available',
                                          style: AppTexts.mediumTextBlack
                                              .copyWith(color: Colors.grey),
                                        ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class FoodItem {
  final String imageUrl;
  final String name;
  final double price;
  final bool isAvailable;

  FoodItem({
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.isAvailable,
  });
}
