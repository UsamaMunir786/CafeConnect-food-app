import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:tabaapp/Constants/constants.dart';
import 'package:tabaapp/Constants/text.dart';
import 'package:tabaapp/State/admin_state.dart';
import 'package:tabaapp/State/foodItem_state.dart';
import 'package:tabaapp/model/addItem_model.dart';
import 'package:tabaapp/model/admin_model.dart';
import 'package:tabaapp/pages/chat_screen_detaile.dart';
import 'package:tabaapp/pages/detail_page.dart';

// import 'package:tabaapp/services/notification_services.dart';


class DashBoard extends StatefulWidget {
  final AdminModel admin;
  const DashBoard({super.key, required this.admin});

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> {
  TextEditingController searchController = TextEditingController();
  
  // NotificationService notificationService = NotificationService();

  @override
  void initState() {
    Provider.of<AddItemState>(
      context,
      listen: false,
    ).fetchMenuItems(widget.admin.id);
    Provider.of<AdminState>(context, listen: false).fetchAdmin();
    
    super.initState();
    
  //   notificationService.initLocalNotifications(); // Initialize local notifications once
  //   notificationService.firebaseInit();            // Setup Firebase onMessage listener
  //   notificationService.requestNotificationPermission();
  //   notificationService.getDeviceToken().then((value){
  //     print('Device token');
  //     print(value);
  //   notificationService.isTokenRefresh();
  //   });
  }

  Widget build(BuildContext context) {
    print('admin Id: ${widget.admin.id}');
    // final state = Provider.of<AddItemState>(context);
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.grey.shade300,
        leading: Container(),
        leadingWidth: 0,
        title: Text(
          widget.admin.name,
          style: TextStyle(
            color: Colors.blue,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              TextField(
                controller: searchController,
                onChanged: (value) {
                  context.read<AddItemState>().searchItems(value);
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.clear, color: Colors.black),
                    onPressed: () {
                      searchController.clear();
                      context.read<AddItemState>().searchItems('');
                    },
                  ),
                  // suffixIcon: const Icon(
                  //   Icons.tune,
                  //   color: Colors.black,
                  //   size: 25,
                  // ),
                  hintText: "Search your favourit food",

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Container(
                height: size.height * 0.2,
                width: size.width * 0.95,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      widget.admin.name == 'x2 Restaurant'
                          ? 'assets/images/X2.jpg'
                          : 'assets/images/subuni.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              const SizedBox(height: 30),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Catagories',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 60,
                child: Consumer<AddItemState>(
                  builder: (context, state, _) {
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: state.categories.length,
                      itemBuilder: (context, index) {
                        final category = state.categories[index];
                        return categoryTile(category, index, state);
                      },
                    );
                  },
                ),
              ),

              SizedBox(height: 20),

              Consumer<AddItemState>(
                builder: (context, state, child) {
                  if (state.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    );
                  }
                  if (state.filteredItems.isEmpty) {
                    return Center(child: Text('No items found'));
                  }

                  return GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.8,
                      mainAxisSpacing: 10.0,
                      crossAxisSpacing: 10,
                    ),
                    itemCount: state.filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = state.filteredItems[index];
                      return FoodTile(item);
                    },
                  );
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (_) =>
                      ChatScreen(otherUserId: widget.admin.id), // correct admin
            ),
          );
        },
        label: Text("Chat", style: AppTexts.headingsWhite),
        icon: Icon(Icons.chat, color: AppConstants.secondaryColor),
        backgroundColor: Colors.pinkAccent,
      ),
    );
  }

  Widget FoodTile(AddItemModel item) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailePage(item: item)),
        );
      },
      child: Card(
        color: Colors.grey.shade200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                item.image,
                height: size.height * 0.15,
                width: size.width * 0.9,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: FittedBox(
                child: Text(
                  item.name,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    'Rs. ${item.price}',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailePage(item: item),
                      ),
                    );
                  },
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        bottomRight: Radius.circular(10),
                      ),
                    ),
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget categoryTile(String name, int categoryindex, AddItemState state) {
    Size size = MediaQuery.of(context).size;
    bool isSelected = state.selectedCategory == name;
    return GestureDetector(
      onTap: () {
        state.filterByCategory(name);
      },
      child: Container(
        height: size.height * 0.08,
        width: size.width * 0.25,
        margin: EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppConstants.btn2color : AppConstants.greydark,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              name,
              style: AppTexts.headingsWhite.copyWith(
                fontSize: size.width * 0.05,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }
}
