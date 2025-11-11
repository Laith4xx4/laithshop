import 'package:laithshop/features/product_image_management/domain/repositories/product_image_repository.dart';

class DeleteProductImage {
  final ProductImageRepository repository;

  DeleteProductImage(this.repository);

  Future<void> call(int id) {
    return repository.deleteProductImage(id);
  }
}
