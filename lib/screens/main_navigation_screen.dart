import 'package:flutter/material.dart';
import 'package:laithshop/features/auth/presentation/pages/login_screen.dart';
import 'package:laithshop/features/auth/presentation/pages/register_screen.dart';
import 'package:laithshop/features/admin_dashboard/presentation/pages/admin_dashboard_screen.dart';
import 'package:laithshop/features/category_management/presentation/pages/category_listing_screen.dart';
import 'package:laithshop/features/product_management/presentation/pages/product_listing_screen.dart';
import 'package:laithshop/features/product_image_management/presentation/pages/product_image_listing_screen.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Main Navigation')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                child: const Text('Go to Login Screen'),
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterScreen(),
                    ),
                  );
                },
                child: const Text('Go to Register Screen'),
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AdminDashboardScreen(),
                    ),
                  );
                },
                child: const Text('Go to Admin Dashboard'),
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CategoryListingScreen(),
                    ),
                  );
                },
                child: const Text('Go to Category Management'),
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductListingScreen(),
                    ),
                  );
                },
                child: const Text('Go to Product Management'),
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductImageListingScreen(productId: 1), // Placeholder productId
                    ),
                  );
                },
                child: const Text('Go to Product Image Management'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
