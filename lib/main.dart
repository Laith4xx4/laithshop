import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laithshop/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:laithshop/features/auth/presentation/pages/login_screen.dart';

// If you use repositories or usecases, import them here
import 'package:laithshop/features/auth/domain/use_cases/login_user.dart';
import 'package:laithshop/features/auth/domain/use_cases/register_user.dart';
import 'package:laithshop/features/auth/data/datasource/auth_api_service.dart';
import 'package:laithshop/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:laithshop/features/admin_dashboard/data/datasources/admin_api_service.dart';
import 'package:laithshop/features/admin_dashboard/data/repositories/admin_repository_impl.dart';
import 'package:laithshop/features/admin_dashboard/domain/use_cases/create_user_profile.dart';
import 'package:laithshop/features/admin_dashboard/domain/use_cases/delete_user_profile.dart';
import 'package:laithshop/features/admin_dashboard/domain/use_cases/get_all_users.dart';
import 'package:laithshop/features/admin_dashboard/domain/use_cases/update_user_profile.dart';
import 'package:laithshop/features/admin_dashboard/presentation/cubit/admin_dashboard_cubit.dart';
import 'package:laithshop/features/category_management/data/datasources/category_api_service.dart';
import 'package:laithshop/features/category_management/data/repositories/category_repository_impl.dart';
import 'package:laithshop/features/category_management/domain/use_cases/create_category.dart';
import 'package:laithshop/features/category_management/domain/use_cases/delete_category.dart';
import 'package:laithshop/features/category_management/domain/use_cases/get_all_categories.dart';
import 'package:laithshop/features/category_management/domain/use_cases/update_category.dart';
import 'package:laithshop/features/category_management/presentation/cubit/category_cubit.dart';
import 'package:laithshop/features/product_management/data/datasources/product_api_service.dart';
import 'package:laithshop/features/product_management/data/repositories/product_repository_impl.dart';
import 'package:laithshop/features/product_management/domain/use_cases/create_product.dart';
import 'package:laithshop/features/product_management/domain/use_cases/delete_product.dart';
import 'package:laithshop/features/product_management/domain/use_cases/get_all_products.dart';
import 'package:laithshop/features/product_management/domain/use_cases/update_product.dart';
import 'package:laithshop/features/product_management/presentation/cubit/product_cubit.dart';
import 'package:laithshop/features/product_image_management/data/datasources/product_image_api_service.dart';
import 'package:laithshop/features/product_image_management/data/repositories/product_image_repository_impl.dart';
import 'package:laithshop/features/product_image_management/domain/use_cases/create_product_image.dart';
import 'package:laithshop/features/product_image_management/domain/use_cases/delete_product_image.dart';
import 'package:laithshop/features/product_image_management/domain/use_cases/get_product_images.dart';
import 'package:laithshop/features/product_image_management/domain/use_cases/update_product_image.dart';
import 'package:laithshop/features/product_image_management/presentation/cubit/product_image_cubit.dart';
import 'package:laithshop/screens/home.dart';
import 'package:laithshop/screens/main_navigation_screen.dart'; // Import the new navigation screen

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Here you can initialize repositories/usecases/local storage
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Setup your dependencies here
    // In real use, replace with real implementations
    final authApiService = AuthApiService();
    final authRepository = AuthRepositoryImpl(authApiService);
    final loginUser = LoginUser(authRepository);
    final registerUser = RegisterUser(authRepository);

    // Admin Dashboard Dependencies
    final adminApiService = AdminApiService();
    final adminRepository = AdminRepositoryImpl(adminApiService);
    final getAllUsers = GetAllUsers(adminRepository);
    final createUserProfile = CreateUserProfile(adminRepository);
    final updateUserProfile = UpdateUserProfile(adminRepository);
    final deleteUserProfile = DeleteUserProfile(adminRepository);

    // Category Management Dependencies
    final categoryApiService = CategoryApiService();
    final categoryRepository = CategoryRepositoryImpl(categoryApiService);
    final getAllCategories = GetAllCategories(categoryRepository);
    final createCategory = CreateCategory(categoryRepository);
    final updateCategory = UpdateCategory(categoryRepository);
    final deleteCategory = DeleteCategory(categoryRepository);

    // Product Management Dependencies
    final productApiService = ProductApiService();
    final productRepository = ProductRepositoryImpl(productApiService);
    final getAllProducts = GetAllProducts(productRepository);
    final createProduct = CreateProduct(productRepository);
    final updateProduct = UpdateProduct(productRepository);
    final deleteProduct = DeleteProduct(productRepository);

    // Product Image Management Dependencies
    final productImageApiService = ProductImageApiService();
    final productImageRepository = ProductImageRepositoryImpl(productImageApiService);
    final getProductImages = GetProductImages(productImageRepository);
    final createProductImage = CreateProductImage(productImageRepository);
    final updateProductImage = UpdateProductImage(productImageRepository);
    final deleteProductImage = DeleteProductImage(productImageRepository);

    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) => AuthCubit(loginUser, registerUser),
        ),
        BlocProvider<AdminDashboardCubit>(
          create: (context) => AdminDashboardCubit(
            getAllUsers,
            createUserProfile,
            updateUserProfile,
            deleteUserProfile,
          ),
        ),
        BlocProvider<CategoryCubit>(
          create: (context) => CategoryCubit(
            getAllCategories,
            createCategory,
            updateCategory,
            deleteCategory,
          ),
        ),
        BlocProvider<ProductCubit>(
          create: (context) => ProductCubit(
            getAllProducts,
            createProduct,
            updateProduct,
            deleteProduct,
          ),
        ),
        BlocProvider<ProductImageCubit>(
          create: (context) => ProductImageCubit(
            getProductImages,
            createProductImage,
            updateProductImage,
            deleteProductImage,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'LaithShop',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: Home(), // Set MainNavigationScreen as home
      ),
    );
  }
}
