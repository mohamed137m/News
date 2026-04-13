import 'package:flutter/material.dart';
import 'package:news/core/constants/app_sizes.dart';

class CustomLebalTextField extends StatelessWidget {
  const CustomLebalTextField({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(fontSize: AppSizes.sp16, fontWeight: FontWeight.bold),
    );
  }
}
