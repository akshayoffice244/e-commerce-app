import 'dart:convert';

import 'package:e_store/core/constants/api_constants.dart';
import 'package:e_store/core/network/api_client.dart';
import 'package:e_store/modules/home/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../core/utils/ApiResponseHelper.dart';

class ProductController extends GetxController {
  final ApiClient _apiClient = ApiClient();
  final productList = <ProductModel>[].obs;
  final isLoading = false.obs;



  @override
  void onInit() async {
    super.onInit();
    await getProductList();
  }

  Future<void> getProductList() async{
    isLoading.value = true;
    try{
      final response = await _apiClient.get(ApiConstants.products);
      if(response.statusCode == 200){

        print("List : ${response.data}");

        productList.addAll(
            (response.data as List).map((json) => ProductModel.fromJson(json)).toList()
        );
      }
    }catch(e){
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print(e.toString());

    }finally{
      isLoading.value = false;
    }

  }

  Future<void> getProductById(String id) async {

  }



}
