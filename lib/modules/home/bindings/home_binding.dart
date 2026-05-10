import 'package:e_store/modules/home/controllers/ProductController.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings{


  @override
  void dependencies(){
  Get.lazyPut(()=> ProductController());

  }
}