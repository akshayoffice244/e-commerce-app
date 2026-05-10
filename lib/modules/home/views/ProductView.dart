import 'package:e_store/modules/home/controllers/ProductController.dart';
import 'package:e_store/modules/home/models/product_model.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';

class Productview extends GetView<ProductController> {
  const Productview({super.key});

  @override
  Widget build(BuildContext context) {
    ProductModel product = Get.arguments["product"];
    print("title : ${product.title}");
    return Scaffold(
      appBar: AppBar(
        title: Text("Product details", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
      ),

      body: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Image.network(
                                product.images != null
                                    ? product.images![0]
                                    : AppStrings.sampleImage,
                                  errorBuilder: (context, error, stackTrace) {
                                    return  Icon(Icons.broken_image, size:  MediaQuery.of(context).size.width); // Fallback widget
                                  }
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "${product.title}",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "Price:\$ ${product.price}",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                    
                        Text(
                          "Description:\$ ${product.description}",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 20,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FilledButton(onPressed: (){}, child: Text("Order Now")),
                            SizedBox(width: 20,),
                            FilledButton(onPressed: (){}, child: Text("Add to Cart")),

                          ],
                        )
                      ],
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
