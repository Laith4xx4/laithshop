import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laithshop/features/product_image_management/domain/entities/product_image.dart';
import 'package:laithshop/features/product_image_management/presentation/cubit/product_image_cubit.dart';
import 'package:laithshop/features/product_image_management/presentation/cubit/product_image_state.dart';
import 'dart:io';

const String _baseImageUrl =
    'http://192.168.100.66:5086/'; // Define your base image URL here

class ProductImageListingScreen extends StatefulWidget {
  final int productId;

  const ProductImageListingScreen({super.key, required this.productId});

  @override
  State<ProductImageListingScreen> createState() =>
      _ProductImageListingScreenState();
}

class _ProductImageListingScreenState extends State<ProductImageListingScreen> {
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _displayOrderController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<ProductImageCubit>().loadProductImages(widget.productId);
  }

  @override
  void dispose() {
    _imageUrlController.dispose();
    _displayOrderController.dispose();
    super.dispose();
  }

  void _clearControllers() {
    _imageUrlController.clear();
    _displayOrderController.clear();
  }

  void _showAddEditImageDialog({ProductImage? image}) {
    if (image != null) {
      _imageUrlController.text = image.imageUrl;
      _displayOrderController.text = image.displayOrder.toString();
    } else {
      _clearControllers();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(image == null ? 'Add Product Image' : 'Edit Product Image'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _imageUrlController,
              decoration: const InputDecoration(labelText: 'Image URL'),
            ),
            TextField(
              controller: _displayOrderController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Display Order'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newImage = ProductImage(
                id: image?.id ?? 0,
                productId: widget.productId,
                imageUrl: _imageUrlController.text,
                displayOrder: int.parse(_displayOrderController.text),
              );
              if (image == null) {
                context.read<ProductImageCubit>().addProductImage(newImage);
              } else {
                context.read<ProductImageCubit>().updateProductImage(newImage);
              }
              Navigator.pop(context);
            },
            child: Text(image == null ? 'Add' : 'Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Images'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddEditImageDialog(),
          ),
        ],
      ),
      body: BlocConsumer<ProductImageCubit, ProductImageState>(
        listener: (context, state) {
          if (state is ProductImageError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
          } else if (state is ProductImageActionSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is ProductImageLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductImageLoaded) {
            return ListView.builder(
              itemCount: state.productImages.length,
              itemBuilder: (context, index) {
                final image = state.productImages[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: SizedBox(
                      width: 50,
                      height: 50,
                      child: image.imageUrl.startsWith('file://')
                          ? Image.file(
                              File(image.imageUrl.replaceFirst('file://', '')),
                              fit: BoxFit.cover,
                            )
                          : Image.network(
                              _baseImageUrl + image.imageUrl,
                              fit: BoxFit.cover,
                            ),
                    ),
                    title: Text('Image ID: ${image.id}'),
                    subtitle: Text('Display Order: ${image.displayOrder}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () =>
                              _showAddEditImageDialog(image: image),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            context
                                .read<ProductImageCubit>()
                                .deleteProductImage(image.id, image.productId);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is ProductImageError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('No product images to display.'));
        },
      ),
    );
  }
}
