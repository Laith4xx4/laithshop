import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laithshop/features/product_image_management/domain/entities/product_image.dart';
import 'package:laithshop/features/product_image_management/domain/use_cases/create_product_image.dart';
import 'package:laithshop/features/product_image_management/domain/use_cases/delete_product_image.dart';
import 'package:laithshop/features/product_image_management/domain/use_cases/get_product_images.dart';
import 'package:laithshop/features/product_image_management/domain/use_cases/update_product_image.dart';
import 'package:laithshop/features/product_image_management/presentation/cubit/product_image_state.dart';

class ProductImageCubit extends Cubit<ProductImageState> {
  final GetProductImages _getProductImages;
  final CreateProductImage _createProductImage;
  final UpdateProductImage _updateProductImage;
  final DeleteProductImage _deleteProductImage;

  ProductImageCubit(
    this._getProductImages,
    this._createProductImage,
    this._updateProductImage,
    this._deleteProductImage,
  ) : super(ProductImageInitial());

  Future<void> loadProductImages(int productId) async {
    emit(ProductImageLoading());
    try {
      final images = await _getProductImages(productId);
      emit(ProductImageLoaded(productImages: images));
    } catch (e) {
      emit(ProductImageError(message: e.toString()));
    }
  }

  Future<void> addProductImage(ProductImage productImage) async {
    emit(ProductImageLoading());
    try {
      await _createProductImage(productImage);
      emit(const ProductImageActionSuccess(message: 'Product image created successfully!'));
      await loadProductImages(productImage.productId); // Reload images after successful creation
    } catch (e) {
      emit(ProductImageError(message: e.toString()));
    }
  }

  Future<void> updateProductImage(ProductImage productImage) async {
    emit(ProductImageLoading());
    try {
      await _updateProductImage(productImage);
      emit(const ProductImageActionSuccess(message: 'Product image updated successfully!'));
      await loadProductImages(productImage.productId); // Reload images after successful update
    } catch (e) {
      emit(ProductImageError(message: e.toString()));
    }
  }

  Future<void> deleteProductImage(int id, int productId) async {
    emit(ProductImageLoading());
    try {
      await _deleteProductImage(id);
      emit(const ProductImageActionSuccess(message: 'Product image deleted successfully!'));
      await loadProductImages(productId); // Reload images after successful deletion
    } catch (e) {
      emit(ProductImageError(message: e.toString()));
    }
  }
}
