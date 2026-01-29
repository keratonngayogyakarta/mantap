import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../controllers/responsive_controller.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final ProductController productController =
      Get.put(ProductController());
  final ResponsiveController responsive =
      Get.put(ResponsiveController());

  @override
  Widget build(BuildContext context) {
    responsive.updateSize(context);

    double cardHeight;
    if (responsive.isDesktop) {
      cardHeight = 460;
    } else if (responsive.isTablet) {
      cardHeight = 440;
    } else {
      cardHeight = 420;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("LOX PREMIUM")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed('/add-product'),
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(() {
          if (productController.products.isEmpty) {
            return const Center(child: Text("Belum ada data"));
          }

          return GridView.builder(
            itemCount: productController.products.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: responsive.gridCount,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              mainAxisExtent: cardHeight,
            ),
            itemBuilder: (context, index) {
              final product = productController.products[index];

              return ProductCard(
                product: product,
                onEdit: () {
                  Get.toNamed('/edit-product', arguments: product);
                },
                onDelete: () {
                  Get.defaultDialog(
                    title: "Hapus Data",
                    middleText:
                        "Yakin mau hapus ${product.name}?",
                    textCancel: "Batal",
                    textConfirm: "Hapus",
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                      productController.deleteProduct(product.id);
                      Get.back();
                    },
                  );
                },
              );
            },
          );
        }),
      ),
    );
  }
}
