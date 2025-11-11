import 'package:laithshop/features/product_image_management/domain/entities/product_image.dart';

class ProductImageModel extends ProductImage {
  const ProductImageModel({
    required int id,
    required int productId,
    required String imageUrl,
    required int displayOrder,
  }) : super(
          id: id,
          productId: productId,
          imageUrl: imageUrl,
          displayOrder: displayOrder,
        );

  factory ProductImageModel.fromJson(Map<String, dynamic> json) {
    return ProductImageModel(
      id: json['productImageId'] as int,
      productId: json['productId'] as int,
      imageUrl: json['imageUrl'] as String,
      displayOrder: json['displayOrder'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productImageId': id,
      'productId': productId,
      'imageUrl': imageUrl,
      'displayOrder': displayOrder,
    };
  }

  Map<String, dynamic> toCreateModel() {
    return {
      'productId': productId,
      'imageUrl': imageUrl,
      'displayOrder': displayOrder,
    };
  }
}
