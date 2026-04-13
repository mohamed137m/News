import 'package:flutter/material.dart';
import 'package:news/core/constants/app_sizes.dart';
import 'package:news/core/theme/ligth_color.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({super.key, required this.child, this.onPressed});
  final String child;
  final Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        fixedSize: Size(MediaQuery.of(context).size.width, AppSizes.h48),
        backgroundColor: LightColor.primaryColor,
      ),
      child: Text(child),
    );
  }
}
