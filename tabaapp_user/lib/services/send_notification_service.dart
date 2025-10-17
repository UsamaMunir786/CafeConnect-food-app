import 'dart:convert';

import 'package:tabaapp/services/service_get_id.dart';
import 'package:http/http.dart' as http;

class SendNotificationService {
  static Future<void> sendNotificationUsingApi({
    required String token,
    required String title,
    required String body,
    required Map<String, dynamic> data,
  }) async{
     String serverKey = await GetServerKey().getServerKeyToken();
     print("Notification server key => ${serverKey}");
     String url = "https://fcm.googleapis.com/v1/projects/foodapp-b01bf/messages:send";

     var headers = <String, String>{
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $serverKey'
     };

     //message

     Map<String, dynamic> message = {
      "message": {
        "token": token,
        "notification": {
          "body": body,
          "title": title
        },
        "data": data
      
      }
     };

     //hit api

     final http.Response response = await http.post(
      Uri.parse(url),
      headers: headers,
      body: jsonEncode(message)
     );

     if(response.statusCode == 200){
      print('Notification send');
     }
     else{
      print('Notification not send');
     }
  }
}