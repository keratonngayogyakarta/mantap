import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../models/product_model.dart';

class SaveProductPage extends StatelessWidget {
  final ProductController controller = Get.find();
  final Product? existing = Get.arguments as Product?;

  final nameC = TextEditingController();
  final priceC = TextEditingController();
  final descC = TextEditingController();
  final imageC = TextEditingController();

  SaveProductPage({super.key}) {
    if (existing != null) {
      nameC.text = existing!.name;
      priceC.text = existing!.price;
      descC.text = existing!.description;
      imageC.text = existing!.imageUrl ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(existing != null ? 'EDIT UNIT' : 'ADD NEW UNIT', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label("Vehicle Name"),
            _textField(nameC, "e.g. BMW M4 Competition"),
            _label("Listing Price (IDR)"),
            _textField(priceC, "e.g. 2.500.000.000", isNumber: true),
            _label("Full Description"),
            _textField(descC, "Describe the vehicle condition...", maxLines: 4),
            _label("Image URL"),
            _textField(imageC, "https://image-link.com/car.jpg"),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                onPressed: () {
                  final p = Product(id: existing?.id ?? '', name: nameC.text, price: priceC.text, description: descC.text, imageUrl: imageC.text);
                  existing != null ? controller.updateProduct(p) : controller.addProduct(p);
                  Get.back();
                },
                child: const Text("SAVE LISTING", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8, top: 16),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87)),
      );

  Widget _textField(TextEditingController controller, String hint, {int maxLines = 1, bool isNumber = false}) => TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: const Color(0xFFF1F1F1),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.all(16),
        ),
      );
}