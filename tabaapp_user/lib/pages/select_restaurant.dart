import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:tabaapp/State/admin_state.dart';
import 'package:tabaapp/pages/dashboard.dart';
import 'package:tabaapp/services/notification_controller.dart';
import 'package:tabaapp/services/notification_screen.dart';
import 'package:tabaapp/services/send_notification_service.dart';
import 'package:badges/badges.dart' as badges;

class SelectRestaurantScreen extends StatefulWidget {
  const SelectRestaurantScreen({super.key});

  @override
  State<SelectRestaurantScreen> createState() => _SelectRestaurantScreenState();
}

class _SelectRestaurantScreenState extends State<SelectRestaurantScreen> {
  
  final NotificationController notificationController = Get.put(NotificationController());

  @override
  void initState() {
    Provider.of<AdminState>(context, listen: false).fetchAdmin();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final admins = Provider.of<AdminState>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        title: InkWell(
          onTap: () async {
            // await SendNotificationService.sendNotificationUsingApi(
            //   token:
            //       "cgmXEtRIS5WfzGOcKS3CDz:APA91bGABW5MMYaRxJ-0mmmrzG44iXNyYwQfPTwq03fbVd0eu9X76qGyh9Xd9595kPfeVcgIW4HHJBUNvsUEzRqx9LDVbABV-Ohw86o5qR-f7prBdD42s9g",
            //   title: "usama",
            //   body: "usama chaudhry",
            //   data: {"screen": "cart"},
            // );
          },
          child: Text('Restaurants'),
        ),
        actions: [
            Obx((){
              return badges.Badge(
              badgeContent: Text('${notificationController.notifications.value}'),
              position: badges.BadgePosition.topEnd(top: 0, end: 3),
              showBadge: notificationController.notifications.value > 0,
              child: IconButton(
               onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>NotificationScreen()));
               },
               icon: Icon(Icons.notifications_active)),
            );
            })
        ],
      ),
      body:
          admins.isLoading
              ? Center(
                child: const CircularProgressIndicator(color: Colors.blue),
              )
              : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: admins.admins.length,
                itemBuilder: (BuildContext context, int index) {
                  final admin = admins.admins[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child:
                        admin.role != 'SuperAdmin'
                            ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: size.height * 0.03),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                                DashBoard(admin: admin),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: size.height * 0.2,
                                    width: size.width * 0.95,
                                    decoration: BoxDecoration(
                                      // color: Colors.amber,
                                      image: DecorationImage(
                                        image: AssetImage(
                                          admin.name == 'x2 Restaurant'
                                              ? 'assets/images/X2.jpg'
                                              : 'assets/images/subuni.jpg',
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                                SizedBox(height: size.height * 0.02),
                                Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: Text(
                                    admin.name,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            )
                            : Container(),
                  );
                },
              ),
    );
  }
}
