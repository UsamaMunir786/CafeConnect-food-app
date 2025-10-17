import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:tabaapp/State/admin_state.dart';
import 'package:tabaapp/pages/chat_screen_detaile.dart';
import 'package:tabaapp/pages/order_history.dart';
import 'package:tabaapp/pages/sigin_page.dart';
import 'package:tabaapp/pages/user_chat_screen.dart';
import 'package:tabaapp/services/service_get_id.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? _pickedImage;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AdminState>(context, listen: false).fetchCurrentUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AdminState>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: Text('Profile'),
        // centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 10),
              GestureDetector(
                onTap: () async {
                  final ImagePicker _picker = ImagePicker();
                  final XFile? image = await _picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (image != null) {
                    setState(() {
                      _pickedImage = File(image.path);
                    });
                  }
                },

                child: CircleAvatar(
                  radius: 40,
                  backgroundImage:
                      _pickedImage != null ? FileImage(_pickedImage!) : null,
                  child:
                      _pickedImage == null
                          ? Icon(Icons.person, size: 40, color: Colors.white)
                          : null,
                  backgroundColor: Colors.grey,
                ),

                // child: CircleAvatar(
                //   radius: 40,
                //   backgroundImage:
                //       _pickedImage != null
                //           ? FileImage(_pickedImage!)
                //           :  NetworkImage(
                //                 'https://media.istockphoto.com/id/2156350954/photo/african-american-woman-opens-online-bank-account-tracks-invoices-and-manages-finances.jpg?s=612x612&w=0&k=20&c=A2TMXgJzBQrj-RNnB74qahg5vER6BLgVD1aOzL8S5X4=',
                //               )
                //               as ImageProvider,
                // ),
              ),
              SizedBox(height: 15),

              Text(
                state.currentUser!.name,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 25),

              _infoCard(Icons.email, 'Email', state.currentUser!.email),
              _infoCard(Icons.person, 'Username', state.currentUser!.name),
              // _infoCard(
              //   Icons.login,
              //   'Login Status',
              //   isLoggedIn ? 'Logged In' : 'Logged Out',
              // ),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => OrderHistory()),
                  );
                },
                icon: Icon(Icons.history, color: Colors.blue, size: 24),

                label: Container(
                  padding: EdgeInsets.all(8),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'View Order History',
                    style: TextStyle(
                      color: const Color.fromARGB(225, 0, 0, 0),
                      fontSize: 16,
                    ),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 60),
                  // backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(height: 10),

              SizedBox(height: 10),

              ElevatedButton.icon(
                onPressed: () async {
                  state.logout();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => SiginPage()),
                  );
                  print('Logout tapped');
                  
                },
                
                icon: Icon(Icons.logout),
                label: Text('Logout'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              // TextButton(onPressed: () async{
              //     GetServerKey getServerKey = GetServerKey();
              //     String acessToken =await getServerKey.getServerKeyToken();
              //     print(acessToken);
              // }, child: Text('helo')),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard(IconData icon, String title, String value) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
        isThreeLine: false,
      ),
    );
  }
}
