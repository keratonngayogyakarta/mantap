import 'package:get/instance_manager.dart';
import 'package:project_bebas_deh/controllers/product_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductController>(() => ProductController());
  }
}