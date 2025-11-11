import 'package:laithshop/features/product_image_management/data/datasources/product_image_api_service.dart';
import 'package:laithshop/features/product_image_management/data/models/product_image_model.dart';
import 'package:laithshop/features/product_image_management/domain/entities/product_image.dart';
import 'package:laithshop/features/product_image_management/domain/repositories/product_image_repository.dart';

class ProductImageRepositoryImpl implements ProductImageRepository {
  final ProductImageApiService remoteDataSource;

  ProductImageRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ProductImage>> getProductImages(int productId) async {
    final imageModels = await remoteDataSource.getProductImages(productId);
    return imageModels.map((model) => model as ProductImage).toList();
  }

  @override
  Future<ProductImage> createProductImage(ProductImage productImage) async {
    final imageModel = ProductImageModel(
      id: 0,
      productId: productImage.productId,
      imageUrl: productImage.imageUrl,
      displayOrder: productImage.displayOrder,
    );
    final createdModel = await remoteDataSource.createProductImage(imageModel);
    return createdModel as ProductImage;
  }

  @override
  Future<ProductImage> updateProductImage(ProductImage productImage) async {
    final imageModel = ProductImageModel(
      id: productImage.id,
      productId: productImage.productId,
      imageUrl: productImage.imageUrl,
      displayOrder: productImage.displayOrder,
    );
    final updatedModel = await remoteDataSource.updateProductImage(imageModel);
    return updatedModel as ProductImage;
  }

  @override
  Future<void> deleteProductImage(int id) async {
    await remoteDataSource.deleteProductImage(id);
  }
}
