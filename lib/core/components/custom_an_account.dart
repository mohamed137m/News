import 'package:flutter/material.dart';
import 'package:news/core/constants/app_sizes.dart';
import 'package:news/core/theme/ligth_color.dart';

class CustomAnAccount extends StatelessWidget {
  const CustomAnAccount({
    super.key,
    required this.title,
    required this.subTitle,
    this.onTap,
  });
  final String title;
  final String subTitle;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(title),
        SizedBox(width: AppSizes.w6),
        GestureDetector(
          onTap: onTap,
          child: Text(
            subTitle,
            style: TextStyle(color: LightColor.primaryColor),
          ),
        ),
      ],
    );
  }
}
