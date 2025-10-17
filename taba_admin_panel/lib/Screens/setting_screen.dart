import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taba_admin_panel/Constants/colors.dart';
import 'package:taba_admin_panel/Constants/text.dart';
import 'package:taba_admin_panel/State/admin_state.dart';
import 'package:taba_admin_panel/widgets/add_restaurant_popup.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  void initState() {
    Provider.of<AuthState>(context, listen: false).fetchAdmin();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AuthState>(context);
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade300,
        title: Text('Settings'),
        actions: [
          if (state.admin != null && state.admin!.role == 'SuperAdmin')
            SizedBox(
              height: size.height * 0.06,
              width: size.width * 0.15,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.btn2color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => showDialog(
                  context: context,
                  builder: (BuildContext context) => AddNewAdminPopUp(),
                ),
                child: Text(
                  'Add Admin',
                  style: AppTexts.elevatedButtonWhite,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Text('Profile', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
                ],
              ),
              Row(
                children: [
                  Container(height: 200,width: 300,
                   decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Row(
                                children: [
                                  Column(children: [
                                    Text('Name:', style: TextStyle(fontWeight: FontWeight.bold),),
                                    SizedBox(height: 30,),
                                     Text('Email:', style: TextStyle(fontWeight: FontWeight.bold),),
                                     SizedBox(height: 30,),
                                       Text('Role:', style: TextStyle(fontWeight: FontWeight.bold),),
                                
                                   
                                  ],),
                                  SizedBox(width: 50,),
                                   Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                   
                                 Text(state.admin!.name),
                                  SizedBox(height: 30,),
                                    Text(state.admin!.email),
                                     SizedBox(height: 30,),
                                    Text(state.admin!.role)
                                  ],),
                                   
                                ],
                              ),
                            ),
                  ),
                ],
              ),
              if (state.admin != null && state.admin!.role == 'SuperAdmin')
              Column(
                children: [
              Row(
                children: [
                  Text('All Admins', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
                ],
              ),
                  StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance.collection('Admin').snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return Center(child: Text('No Admins Found'));
                      }
                  
                      final admins = snapshot.data!.docs;
                  
                      return ListView.builder(
                        itemCount: admins.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final admin = admins[index].data() as Map<String, dynamic>;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildColumn('Name', admin['name']),
                                _buildColumn('Email', admin['email']),
                                _buildColumn('Role', admin['role']),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColumn(String heading, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(heading, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Text(value),
      ],
    );
  }
}
