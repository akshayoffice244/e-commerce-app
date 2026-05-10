import 'package:dio/dio.dart';
import 'package:e_store/core/constants/api_endpoints.dart';
import 'package:e_store/core/utils/ApiResponseHelper.dart';
import 'package:e_store/core/utils/storage_provider.dart';
import 'package:e_store/modules/auth/models/UserModel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/api_client.dart';
import '../../../routes/app_pages.dart';

class AuthController extends GetxController {
  final ApiClient _apiClient = ApiClient();
 // final StorageProvider _storageProvider = StorageProvider();
  var emailController = TextEditingController().obs;
  var passwordController = TextEditingController().obs;

  Future<void> login() async {
    if (_validate()) {
      if (_isPasswordValid()) {
        final userDetails = RegisterUserDetails(
          email: emailController.value.text,
          password: passwordController.value.text,
        );
        try{
        final response = await _apiClient.post(ApiEndpoints.auth, data:  userDetails.toJson());
        if(response.statusCode == 201){
          Tokens tokens = Tokens.fromJson(response.data);
          StorageProvider.saveAccessToken(tokens.accessToken!);
          print("access tokaen ${StorageProvider.getAccessToken()}");
          ApiResponseHelper.handleResponse(response.statusCode ?? 400, response.statusMessage ?? "Something went wrong!");
          await Future.delayed(Duration(seconds: 3));
          Get.offNamed(Routes.HOME);
        }else{
          ApiResponseHelper.handleResponse(response.statusCode ?? 400, response.statusMessage ?? "Something went wrong!");
        }
        }on DioException catch(e){
          Get.snackbar(
            'Error',
            e.toString(),
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }


      }
    }
  }

  bool _validate() {
    if (emailController.value.text.isEmpty ||
        !GetUtils.isEmail(emailController.value.text)) {
      Get.snackbar('Error', 'Please enter a valid email');
      return false;
    }
    return true;
  }

  bool _isPasswordValid() {
    if (passwordController.value.text.isEmpty) {
      Get.snackbar('Error', 'Please enter a valid password');

      return false;
    }
    return true;
  }

  @override
  void onClose() {
    emailController.value.dispose();
    passwordController.value.dispose();
    super.onClose();
  }
}
