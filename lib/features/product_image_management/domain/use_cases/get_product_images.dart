import 'package:laithshop/features/product_image_management/domain/entities/product_image.dart';
import 'package:laithshop/features/product_image_management/domain/repositories/product_image_repository.dart';

class GetProductImages {
  final ProductImageRepository repository;

  GetProductImages(this.repository);

  Future<List<ProductImage>> call(int productId) {
    return repository.getProductImages(productId);
  }
}
