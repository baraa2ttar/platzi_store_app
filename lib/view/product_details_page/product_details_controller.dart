import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../models/product_model.dart';

class ProductDetailsController extends GetxController {
  var product = Rxn<Product>();
  var isLoading = false.obs;
  var error = ''.obs;
  var currentImageIndex = 0.obs;

  Future<void> fetchProductDetails(String slug) async {
    isLoading.value = true;
    error.value = '';
    currentImageIndex.value = 0;

    try {
      final response = await http.get(
        Uri.parse('https://api.escuelajs.co/api/v1/products/slug/$slug'),
      );

      print(
        'ProductDetailsController: Response status: ${response.statusCode}',
      );
      print('ProductDetailsController: Response body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        product.value = Product.fromJson(data);
        error.value = '';
        print(
          'ProductDetailsController: Product loaded successfully: ${product.value?.title}',
        );
      } else if (response.statusCode == 404) {
        error.value = 'Product not found';
        print('ProductDetailsController: Product not found');
      } else {
        error.value = 'Failed to load product: ${response.statusCode}';
        print(
          'ProductDetailsController: Failed to load product: ${response.statusCode}',
        );
      }
    } catch (e) {
      error.value = 'Error: $e';
      print('ProductDetailsController: Error fetching product: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void setCurrentImageIndex(int index) {
    currentImageIndex.value = index;
  }

  void clearProduct() {
    product.value = null;
    error.value = '';
    currentImageIndex.value = 0;
  }
}
