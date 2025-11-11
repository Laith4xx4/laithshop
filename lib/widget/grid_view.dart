import 'package:flutter/material.dart';

class CustomGridView extends StatelessWidget {
  final List<String> items;
  final void Function(String)? onItemTap;

  const CustomGridView({super.key, required this.items, this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // يمكنك تغيير هذا لعدد الأعمدة التي تريدها
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8, // نسبة العرض إلى الارتفاع لكل عنصر
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            if (onItemTap != null) {
              onItemTap!(items[index]);
            }
          },
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.category, size: 40, color: Colors.blueAccent),
                const SizedBox(height: 8),
                Text(
                  items[index],
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text('تفاصيل', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        );
      },
    );
  }
}
