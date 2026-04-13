import 'package:flutter/material.dart';
import 'package:news/core/constants/app_sizes.dart';

class ViewAllComponent extends StatelessWidget {
  const ViewAllComponent({
    super.key,
    required this.title,
    this.color,
    required this.onTap,
  });
  final String title;
  final Color? color;
  final Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.pW12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color ?? Colors.white,
              fontSize: AppSizes.sp16,
              fontWeight: FontWeight.w700,
            ),
          ),
          InkWell(
            onTap: onTap,
            child: Text(
              'View all',
              style: TextStyle(
                color: color ?? Colors.white,
                fontSize: AppSizes.sp16,
                fontWeight: FontWeight.w400,
                decoration: TextDecoration.underline,
                decorationColor: color ?? Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
