import 'package:laithshop/features/product_image_management/domain/entities/product_image.dart';

abstract class ProductImageRepository {
  Future<List<ProductImage>> getProductImages(int productId);
  Future<ProductImage> createProductImage(ProductImage productImage);
  Future<ProductImage> updateProductImage(ProductImage productImage);
  Future<void> deleteProductImage(int id);
}
