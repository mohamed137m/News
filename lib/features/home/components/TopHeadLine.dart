import 'package:flutter/material.dart';
import 'package:news/core/components/cached_network_image.dart';
import 'package:news/core/components/top_head_line_shimmer.dart';
import 'package:news/core/constants/app_sizes.dart';
import 'package:news/core/enums/request_status_enum.dart';
import 'package:news/features/home/components/bloc_category.dart';
import 'package:news/features/home/controller/home_controller.dart';
import 'package:news/features/home/view/NewsDetailsScreen.dart';
import 'package:provider/provider.dart';

class TopHeadLine extends StatelessWidget {
  const TopHeadLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (BuildContext context, controller, Widget? child) {
        return switch (controller.newsTopHeadlinesStatus) {
          RequestStatusEnum.loading => TopHeadLineShimmer(),
          RequestStatusEnum.error => SliverToBoxAdapter(
            child: Center(
              child: Text(controller.errorMessage ?? 'An error occurred'),
            ),
          ),
          RequestStatusEnum.loaded => SliverList.builder(
            itemCount: controller.newsTopHeadlinesList.length,
            itemBuilder: (BuildContext context, int index) {
              final model = controller.newsTopHeadlinesList[index];
              return Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NewsDetailsScreen(model: model),
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: AppSizes.pH8,
                        horizontal: AppSizes.pW16,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppSizes.r8),
                        child: CustomCachedNetworkImage(
                          cachedImageNetwork: model.urlToImage,
                          height: AppSizes.h80,
                          width: AppSizes.h140,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSizes.w8),
                  Expanded(child: BlocCategory(model: model)),
                ],
              );
            },
          ),
        };
      },
    );
  }
}
