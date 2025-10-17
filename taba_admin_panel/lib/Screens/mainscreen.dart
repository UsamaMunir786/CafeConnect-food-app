import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taba_admin_panel/Screens/chat_least_screen.dart';
import 'package:taba_admin_panel/Screens/chat_view_screen.dart';
import 'package:taba_admin_panel/Screens/dashboard_screen.dart';
import 'package:taba_admin_panel/Screens/login_screen.dart';
import 'package:taba_admin_panel/Screens/setting_screen.dart';
import 'package:taba_admin_panel/Screens/view_order_screen.dart';
import 'package:taba_admin_panel/State/add_item_state.dart';
import 'package:taba_admin_panel/State/admin_state.dart';
import 'package:taba_admin_panel/widgets/dashboard_button.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});
  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  int _selectedIndex = 0;

@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    Provider.of<AuthState>(context, listen: false).fetchAdmin();
    Provider.of<AddItemState>(context, listen: false).fetchMenuItems();
    Provider.of<AddItemState>(context, listen: false).fetchOrdersOfRestaurant();
  });
}


  final List<Widget> _screens = [
    const AdminDashBoard(),
    const ViewOrderScreen(),
    const SettingScreen(),
    const AdminChatScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AuthState>(context, listen: false);
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SizedBox(
        height: size.height,
        child: Row(
          children: [
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  SizedBox(
                    child: Image.asset(
                      'assets/images/food_adminlogo.png',
                      height: size.height * 0.2,
                      width: size.width * 0.15,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 20),
                  DashboardButton(
                    title: 'Food Menu',
                    icon: Icons.restaurant_menu_outlined,
                    isSelected: _selectedIndex == 0,
                    onpressed: () => _updateIndex(0),
                  ),
        
                  DashboardButton(
                    title: 'Orders',
                    icon: Icons.access_time_rounded,
                    isSelected: _selectedIndex == 1,
                    onpressed: () => _updateIndex(1),
                  ),
        
                  DashboardButton(
                    title: 'Settings',
                    icon: Icons.settings_outlined,
                    isSelected: _selectedIndex == 2,
                    onpressed: () => _updateIndex(2),
                  ),
                  DashboardButton(
                    title: 'Chats', 
                    icon: Icons.chat_bubble_outline, 
                    isSelected: _selectedIndex == 3,
                    onpressed: () => _updateIndex(3), 
                    ),
                  DashboardButton(
                    title: 'Logout',
                    icon: Icons.logout,
                    isSelected: _selectedIndex == 4,
                    onpressed: () async {
                      await state.logoutAdmin();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            Expanded(
              child: _screens[_selectedIndex],
                  // _selectedIndex < 3 ? _screens[_selectedIndex] : Container(),
            ),
          ],
        ),
      ),
    );
  }

  void _updateIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
}
