import 'package:flutter/services.dart' show rootBundle;
import 'package:googleapis_auth/auth_io.dart';

Future<void> printAccessToken() async {
  try {
    // ✅ Load from assets
    final jsonString = await rootBundle.loadString('assets/firebase-service-account.json');
    final serviceAccount = ServiceAccountCredentials.fromJson(jsonString);

    final scopes = ['https://www.googleapis.com/auth/firebase.messaging'];

    final client = await clientViaServiceAccount(serviceAccount, scopes);
    final token = client.credentials.accessToken.data;

    print('✅ Access Token: $token');
  } catch (e) {
    print('❌ Failed to get access token: $e');
  }
}
