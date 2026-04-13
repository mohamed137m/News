import 'package:flutter/material.dart';
import 'package:news/core/constants/app_sizes.dart';

class CustomTextTitle extends StatelessWidget {
  const CustomTextTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Welcome to Newts',
      style: TextStyle(fontSize: AppSizes.sp20, fontWeight: FontWeight.bold),
    );
  }
}
