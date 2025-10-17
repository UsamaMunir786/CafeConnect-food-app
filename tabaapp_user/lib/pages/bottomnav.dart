import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tabaapp/State/admin_state.dart';
import 'package:tabaapp/State/foodItem_state.dart';
import 'package:tabaapp/pages/order.dart';
import 'package:tabaapp/pages/profile.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:tabaapp/pages/select_restaurant.dart';

class BottomNav extends StatefulWidget {
  BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late List<Widget> pages;

  late SelectRestaurantScreen DashBoardPage;
  late Order OrderPage;
  late ProfilePage profilePage;
  int CurrentTabIndex = 0;

  @override
  void initState() {
    DashBoardPage = SelectRestaurantScreen();
    OrderPage = Order();
    profilePage = ProfilePage();
    pages = [DashBoardPage, OrderPage, profilePage];

    // Provider.of<AddItemState>(context, listen: false).fetchMenuItems();
    Provider.of<AdminState>(context, listen: false).fetchAdmin();
    Provider.of<AdminState>(context, listen: false).fetchCurrentUser();
    Provider.of<AddItemState>(
      context,
      listen: false,
    ).fetchOrdersOfCurrentUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        // height: 50,
        backgroundColor: Colors.white,
        color: Colors.black,
        animationDuration: Duration(milliseconds: 500),
        onTap: (int index) {
          setState(() {
            CurrentTabIndex = index;
          });
        },

        items: [
          Icon(Icons.home_outlined, color: Colors.white, size: 20),
          Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 20),
          Icon(Icons.person_2, color: Colors.white, size: 20),
        ],
      ),
      body: pages[CurrentTabIndex],
    );
  }
}
