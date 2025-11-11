import 'package:flutter/material.dart';
import 'package:laithshop/widget/custom_card.dart';

class CustomListView extends StatelessWidget {
  final List<String> items; // البيانات التي ستُعرض
  final void Function(String)? onItemTap; // حدث الضغط على العنصر

  const CustomListView({super.key, required this.items, this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return CustomCard(
            color: Colors.white,
          elevation: 3,
           margin: const EdgeInsets.symmetric(vertical: 8),
           shape: RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(12),
           ),
          child:ListTile(
            leading: const Icon(Icons.shopping_bag, color: Colors.blueAccent),
            title: Text(items[index]),
            subtitle: const Text('اضغط للمزيد من التفاصيل'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              if (onItemTap != null) {
                onItemTap!(items[index]);
              }
              },
          ),
        );

        // Card(
        //   elevation: 3,
        //   margin: const EdgeInsets.symmetric(vertical: 8),
        //   shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.circular(12),
        //   ),
        //   child: ListTile(
        //     leading: const Icon(Icons.shopping_bag, color: Colors.blueAccent),
        //     title: Text(items[index]),
        //     subtitle: const Text('اضغط للمزيد من التفاصيل'),
        //     trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        //     onTap: () {
        //       if (onItemTap != null) {
        //         onItemTap!(items[index]);
        //       }
        //     },
        //   ),
        // );
      },
    );
  }
}
