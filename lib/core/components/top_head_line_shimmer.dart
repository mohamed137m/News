import 'package:flutter/material.dart';
import 'package:news/core/constants/app_sizes.dart';
import 'package:shimmer/shimmer.dart';

class TopHeadLineShimmer extends StatelessWidget {
  const TopHeadLineShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: 6,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: AppSizes.pH8,
            horizontal: AppSizes.pW16,
          ),
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.r8),
                  child: Container(
                    height: AppSizes.h80,
                    width: AppSizes.h140,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: AppSizes.w8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: AppSizes.h16,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(AppSizes.r8),
                        ),
                      ),
                      SizedBox(height: AppSizes.h10),
                      Container(
                        height: AppSizes.h14,
                        width: AppSizes.w200,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(AppSizes.r8),
                        ),
                      ),
                      SizedBox(height: AppSizes.h10),
                      Container(
                        height: AppSizes.h12,
                        width: AppSizes.w150,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(AppSizes.r8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
