

import 'package:esewa_flutter_sdk/esewa_config.dart';
import 'package:esewa_flutter_sdk/esewa_flutter_sdk.dart';
import 'package:esewa_flutter_sdk/esewa_payment.dart';
import 'package:esewa_flutter_sdk/esewa_payment_success_result.dart';
import 'package:flutter/material.dart';
import 'package:stateclasswork/utils/esewa_id.dart';

class EsewaRepository {
  pay(String id, String name, String price, Function(String, Color) onSuccess){
    EsewaFlutterSdk.initPayment(esewaConfig: EsewaConfig(clientId: EsewaId.client_id, secretId: EsewaId.secretKey, environment: Environment.test), 
    esewaPayment: EsewaPayment(productId: id, productName: name, productPrice: price, callbackUrl: ""),
    
   onPaymentSuccess: (EsewaPaymentSuccessResult successResult){
    onSuccess("payment success in $name", Colors.green);
   },
   onPaymentFailure: (){
    onSuccess("failed to payment $name", Colors.green);
   },
   onPaymentCancellation: (){
    onSuccess("Cancelled $name", Colors.green);
   }
    );
  }
}