import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class ApiResponseHelper {
  static void handleResponse(int responseCode, String responseMessage) {
    switch (responseCode) {
      case 201:
      case 200:
        Get.snackbar(
          "Success",
          responseMessage,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        break;

      case 400:
        Get.snackbar(
          "Error",
          responseMessage,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        break;
    }
  }
}
