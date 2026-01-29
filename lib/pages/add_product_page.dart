import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../models/product_model.dart';
import '../widgets/custom_text_field.dart';

class AddProductPage extends StatelessWidget {
  // Ambil instance controller yang sudah di-put di HomePage
  final ProductController controller = Get.find();

  final nameC = TextEditingController();
  final priceC = TextEditingController();
  final descC = TextEditingController();
  final imageC = TextEditingController();

  AddProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Mobil'),
        backgroundColor: const Color.fromARGB(255, 124, 90, 143),
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 239, 216, 255),
              Color.fromARGB(255, 190, 118, 216),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CustomTextField(controller: nameC, label: 'Nama Mobil'),
              CustomTextField(controller: priceC, label: 'Harga'),
              CustomTextField(controller: descC, label: 'Deskripsi', maxLines: 3),
              CustomTextField(controller: imageC, label: 'URL Gambar', isOptional: true),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  if (nameC.text.isEmpty || priceC.text.isEmpty) {
                    Get.snackbar("Error", "Nama dan Harga wajib diisi");
                    return;
                  }
                  
                  controller.addProduct(
                    Product(
                      name: nameC.text,
                      price: priceC.text,
                      description: descC.text,
                      imageUrl: imageC.text.isEmpty ? null : imageC.text,
                    ),
                  );
                  Get.back(); 
                },
                child: const Text('Simpan', style: TextStyle(fontSize: 16)),
              ) 
            ],
          ),
        ),
      ),
    );
  }
}