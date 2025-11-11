import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title; // عنوان الـ AppBar
  final bool centerTitle; // هل العنوان في المنتصف؟
  final List<Widget>? actions; // الأزرار الجانبية (مثل أيقونة البحث)
  final Widget? leading; // الأيقونة في بداية الـ AppBar

  const CustomAppBar({
    super.key,
    required this.title,
    this.centerTitle = true,
    this.actions,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      centerTitle: centerTitle,
      backgroundColor: Colors.blueAccent,
      elevation: 3,
      leading: leading,
      actions: actions,
    );
  }

  // ضروري لتحديد ارتفاع الـ AppBar
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
