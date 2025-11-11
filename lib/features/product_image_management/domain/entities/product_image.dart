import 'package:equatable/equatable.dart';

class ProductImage extends Equatable {
  final int id;
  final int productId;
  final String imageUrl;
  final int displayOrder;

  const ProductImage({
    required this.id,
    required this.productId,
    required this.imageUrl,
    required this.displayOrder,
  });

  @override
  List<Object?> get props => [
        id,
        productId,
        imageUrl,
        displayOrder,
      ];
}
