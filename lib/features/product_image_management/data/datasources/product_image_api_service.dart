import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:laithshop/features/product_image_management/data/models/product_image_model.dart';

class ProductImageApiService {
  final String _baseUrl = 'http://192.168.100.66:5086/api/ProductImages';

  Future<List<ProductImageModel>> getProductImages(int productId) async {
    final response = await http.get(Uri.parse('$_baseUrl?productId=$productId'));

    if (response.statusCode == 200) {
      final dynamic decodedData = json.decode(response.body);
      if (decodedData is List) {
        return decodedData.map((json) => ProductImageModel.fromJson(json)).toList();
      } else if (decodedData is Map && decodedData.containsKey('\$values')) {
        final List<dynamic> imageList = decodedData['\$values'];
        return imageList.map((json) => ProductImageModel.fromJson(json)).toList();
      } else if (decodedData is Map && decodedData.isEmpty) {
        return [];
      } else {
        throw Exception(
            'Unexpected response format for product images: $decodedData');
      }
    } else {
      throw Exception(
          'Failed to load product images: ${response.statusCode}');
    }
  }

  Future<ProductImageModel> createProductImage(ProductImageModel productImage) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(productImage.toCreateModel()),
    );

    if (response.statusCode == 201) {
      return ProductImageModel.fromJson(json.decode(response.body));
    } else {
      throw Exception(
          'Failed to create product image: ${response.statusCode} - ${response.body}');
    }
  }

  Future<ProductImageModel> updateProductImage(ProductImageModel productImage) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/${productImage.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(productImage.toJson()),
    );

    if (response.statusCode == 200) {
      return ProductImageModel.fromJson(json.decode(response.body));
    } else {
      throw Exception(
          'Failed to update product image: ${response.statusCode} - ${response.body}');
    }
  }

  Future<void> deleteProductImage(int id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/$id'));

    if (response.statusCode != 204) {
      throw Exception('Failed to delete product image');
    }
  }
}
