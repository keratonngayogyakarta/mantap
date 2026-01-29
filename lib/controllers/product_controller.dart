import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref("products");
  var products = <Product>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() {
    _dbRef.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data != null) {
        products.value = data.entries.map((e) {
          return Product.fromJson(Map<String, dynamic>.from(e.value), e.key);
        }).toList();
      } else {
        products.clear();
      }
    });
  }

  Future<void> addProduct(Product product) async {
    try {
      await _dbRef.push().set(product.toMap());
      Get.snackbar("Sukses", "Mobil berhasil dipasang!");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      await _dbRef.child(product.id).update(product.toMap());
      Get.snackbar("Sukses", "Data berhasil diperbarui");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // DELETE: Hapus data dari node
  Future<void> deleteProduct(String id) async {
    try {
      await _dbRef.child(id).remove();
      Get.snackbar("Sukses", "Data berhasil dihapus");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }
}