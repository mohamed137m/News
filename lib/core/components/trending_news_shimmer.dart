import 'package:flutter/material.dart';
import 'package:news/core/constants/app_sizes.dart';
import 'package:shimmer/shimmer.dart';

class TrendingNewsShimmer extends StatelessWidget {
  const TrendingNewsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,

      child: ListView.separated(
        padding: EdgeInsets.only(left: 16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(width: AppSizes.w240, color: Colors.white),
          );
        },
        separatorBuilder: (context, index) => SizedBox(width: AppSizes.w16),
        itemCount: 9,
      ),
    );
  }
}
