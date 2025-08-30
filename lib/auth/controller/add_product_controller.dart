import 'dart:convert';

import 'package:crud/auth/view/read_product_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';

class AddProductController extends GetxController {

  final isLoading = false.obs;

  Future<void> AppProduct({
    required String productName,
    required String productCode,
    required String productImage,
    required String totalPrice,
    required String unitPrice,
  })async{
    isLoading.value = true;
    Map<String,dynamic> body = {
      "ProductName" : productName,
      "ProductCode": productCode,
      "Img": productImage,
      "TotalPrice": totalPrice,
      "unitPrice": unitPrice
    };
    try{
      final response = await post(Uri.parse("https://crud.teamrabbil.com/api/v1/CreateProduct"),
      headers: {
        "Content-Type": "application/json",
      },
        body: jsonEncode(body),

      );
      if(response.statusCode==200){
        Get.snackbar(
            'Successful', "Product Add Successfully.",
            backgroundColor: Colors.green,
            colorText: Colors.white,
        );
        Get.to(ReadProductScreen());
      }else{
        final errorData = jsonDecode(response.body);
        String errorMessage = errorData['message'] ?? "Fail to add Product";
        Get.snackbar(
            'Error', errorMessage,
            backgroundColor: Colors.green,
            colorText: Colors.white
        );
      }

      
    }catch(e){
      Get.snackbar(
          'Error', "Somethings wants wrong. ${e.toString()}",
        backgroundColor: Colors.red,
        colorText: Colors.white
      );
    }
    finally{
      isLoading.value = false;
    }
  }


}