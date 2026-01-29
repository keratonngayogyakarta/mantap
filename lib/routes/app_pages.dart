import 'package:get/get.dart';
import 'package:project_bebas_deh/bindings/app_binding.dart';
import 'package:project_bebas_deh/pages/add_product_page.dart';
import 'package:project_bebas_deh/pages/home_page.dart';
import 'package:project_bebas_deh/pages/save_product_page.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.addProduct,
      page: () => AddProductPage(),
      binding: MainBinding()
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomePage(),
      binding: MainBinding()
    ),
    GetPage(
      name: AppRoutes.saveProduct,
      page: () => SaveProductPage(),
      binding: MainBinding()
    ),
  ];
}