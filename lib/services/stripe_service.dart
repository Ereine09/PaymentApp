import 'dart:convert';

import 'package:http/http.dart' as http;
import '../config/stripe_config.dart';

class  StripeService {
  static const Map<String, String> _testTokens = {
    '1234567898765432' : 'tok_visa',
    '0987654321234567' : 'tok_visa_debit',
    '9876543210123456' : 'tok_mastercard',
    '2345678901234567' : 'tok_visa_mastercard_debit',
    '8765432123456789' : 'tok_chargeDeclined',
    '7654321012345678' : 'tok_chargeDeclinedInsufficientFunds',
  };

  static Future<Map<String, dynamic>> processPayment({
    required double amount,
    required String cardNumber,
    required String expMonth,
    required String expYear,
    required String cvc,
  }) async {
    final amountInCentavos = (amount * 100).round().toString();
    final cleanCard = cardNumber.replaceAll('', '');
    final token = _testTokens[cleanCard];

    if(token == null){
      return{
        'success' : false,
        'error' : 'Invalid card number. Use 0987654321234567 (success)',
      };
    }
    try{
      final response = await http.post(
        Uri.parse('${StripeConfig.apiUrl}/payment_intents'),

        headers: {
          'Authorization': 'Bearer ${StripeConfig.secretKey}',
          'Content-Type': 'application/x-www-form-urlencoded',

        },

        body: {
          'amount': amountInCentavos,
          'currency': 'php',
          'payment_method_data[type]': 'card',
          'payment_method_types[]': 'card',
          'payment_method_data[card][token]' : token,
          'confirm': 'true',
        },
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['status'] == 'succeeded') {


        return {
          'success': true,
          'id': data['id'],
          'amount' : data['amount'] / 100,
          'status' : data['status'],
        };
      } else {
        return {
          'success': false,
          'error': data['error']?['message'] ?? 'Payment failed',
        };
      }
    } catch (e){
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }
}