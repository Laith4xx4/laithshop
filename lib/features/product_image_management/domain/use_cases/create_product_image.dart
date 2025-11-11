import 'package:laithshop/features/product_image_management/domain/entities/product_image.dart';
import 'package:laithshop/features/product_image_management/domain/repositories/product_image_repository.dart';

class CreateProductImage {
  final ProductImageRepository repository;

  CreateProductImage(this.repository);

  Future<ProductImage> call(ProductImage productImage) {
    return repository.createProductImage(productImage);
  }
}
