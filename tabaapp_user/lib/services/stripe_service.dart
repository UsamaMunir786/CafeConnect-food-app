import 'package:dio/dio.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:tabaapp/Constants/payment_api.dart';

class StripeService {

  StripeService._();

  static final StripeService instance = StripeService._();

  Future<void> makePayment(int amount) async{

    try{
     String? paymentIntentClientSecret = await _createPaymentInentent(amount.toInt(), "usd");
       if(paymentIntentClientSecret == null){
        return;
       }
       await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntentClientSecret,
          merchantDisplayName: 'usama'
        )
        );
        await _processPayment();
    }catch(e){
      print(e);
    }
  }

  Future<String?> _createPaymentInentent(int amount, String currency) async{
     
     try{

      Dio dio = Dio();

      Map<String, dynamic> data = {
        "amount": _calculateAmount(amount),
        "currency": currency
      };

      var response = await dio.post("https://api.stripe.com/v1/payment_intents", data: data,
       options: Options(
        contentType: Headers.formUrlEncodedContentType,
        headers: {
          "Authorization": "Bearer $stripSecretkey",
          "Content-Type": "application/x-www-form-unlencoded"
        }
       )
      );
      print(response);
      if(response.data != null){
        print(response.data);
        return response.data['client_secret'];
      }
      return null;

     }catch(e){
      print(e);
     }
     return null;  
  }

  Future<void> _processPayment() async{
     try{
      await Stripe.instance.presentPaymentSheet();
      await Stripe.instance.confirmPaymentSheetPayment();
     }catch(e){
         print(e);
     }
  }

  String _calculateAmount(int amount){
      final calculateAmount = amount * 100;
      return calculateAmount.toString();
  }
}