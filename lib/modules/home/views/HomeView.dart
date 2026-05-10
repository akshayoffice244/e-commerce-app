import 'package:e_store/modules/home/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../core/constants/app_strings.dart';
import '../../../routes/app_pages.dart';
import '../controllers/ProductController.dart';

class HomeView extends GetView<ProductController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: Text("E commerce", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Obx(
                    () => ListView.builder(
                      itemCount: productController.productList.length,
                      itemBuilder: (context, index) {
                        ProductModel product =
                            productController.productList[index];
                        return Card(
                          child: ListTile(
                            contentPadding: EdgeInsets.all(5),
                            leading: Image.network(
                              product.images != null &&
                                      product.images!.isNotEmpty
                                  ? product.images![0]
                                  : AppStrings.sampleImage,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.broken_image,
                                  size: 70,
                                ); // Fallback widget
                              },
                              width: 70,
                              height: 70,
                            ),
                            title: Text(product.title!),
                            subtitle: Text(
                              "Price: \$ ${product.price.toString()}",
                            ),
                            trailing: FilledButton(
                              onPressed: () {
                                Get.toNamed(
                                  Routes.PRODUCT,
                                  arguments: {"product": product},
                                );
                              },
                              child: Text("Buy Now"),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
