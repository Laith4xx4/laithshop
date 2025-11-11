import 'package:flutter/material.dart';
import 'package:laithshop/widget/appbar.dart';
import 'package:laithshop/widget/listviwe.dart';
import 'package:laithshop/widget/custom_button.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

final products = [
  'هاتف سامسونج',
  'لابتوب HP',
  'سماعة بلوتوث',
  'ماوس لاسلكي',
  'كيبورد ميكانيكي',
  'هاتف سامسونج',
  'لابتوب HP',
  'سماعة بلوتوث',
  'ماوس لاسلكي',
  'كيبورد ميكانيكي',
];

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'الصفحة الرئيسية',
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // تنفيذ عند الضغط على البحث
            },
          ),
        ],
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.person)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.6,
              child: CustomListView(
                items: products,
                onItemTap: (item) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('تم اختيار: $item')));
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomButton(
                text: 'زر مخصص في الصفحة الرئيسية',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم الضغط على الزر المخصص')),
                  );
                },
                color: Colors.yellowAccent,
                textColor: Colors.black,
                borderRadius: BorderRadius.circular(12),
                elevation: 5,
                textStyle: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  

                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
