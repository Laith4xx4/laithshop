import 'package:equatable/equatable.dart';
import 'package:laithshop/features/product_image_management/domain/entities/product_image.dart';

abstract class ProductImageState extends Equatable {
  const ProductImageState();

  @override
  List<Object> get props => [];
}

class ProductImageInitial extends ProductImageState {}

class ProductImageLoading extends ProductImageState {}

class ProductImageLoaded extends ProductImageState {
  final List<ProductImage> productImages;

  const ProductImageLoaded({required this.productImages});

  @override
  List<Object> get props => [productImages];
}

class ProductImageError extends ProductImageState {
  final String message;

  const ProductImageError({required this.message});

  @override
  List<Object> get props => [message];
}

class ProductImageActionSuccess extends ProductImageState {
  final String message;

  const ProductImageActionSuccess({required this.message});

  @override
  List<Object> get props => [message];
}
