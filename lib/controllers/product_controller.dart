import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/product_model.dart';

class ProductController extends GetxController {
  var products = <Product>[].obs;
  var isLoading = false.obs;
  var error = ''.obs;
  var selectedCategoryId =
      0.obs; // 0 means no category selected (show all products)

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    isLoading.value = true;
    error.value = '';

    try {
      final response = await http.get(
        Uri.parse('https://api.escuelajs.co/api/v1/products'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        products.value = data.map((json) => Product.fromJson(json)).toList();
      } else {
        error.value = 'Failed to load products';
      }
    } catch (e) {
      error.value = 'Error: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchProductsByCategory(int categoryId) async {
    isLoading.value = true;
    error.value = '';
    selectedCategoryId.value = categoryId;

    try {
      final response = await http.get(
        Uri.parse(
          'https://api.escuelajs.co/api/v1/products/$categoryId/related',
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        products.value = data.map((json) => Product.fromJson(json)).toList();
      } else {
        error.value = 'Failed to load related products';
      }
    } catch (e) {
      error.value = 'Error: $e';
    } finally {
      isLoading.value = false;
    }
  }

  void showAllProducts() {
    selectedCategoryId.value = 0;
    fetchProducts();
  }

  void refreshProducts() {
    if (selectedCategoryId.value == 0) {
      fetchProducts();
    } else {
      fetchProductsByCategory(selectedCategoryId.value);
    }
  }
}
