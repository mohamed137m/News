import 'package:flutter/material.dart';
import 'package:news/core/components/cached_network_image.dart';
import 'package:news/core/components/trending_news_shimmer.dart';
import 'package:news/core/constants/app_sizes.dart';
import 'package:news/core/constants/assets.dart';
import 'package:news/core/enums/request_status_enum.dart';
import 'package:news/core/extension/date_time_extension.dart';
import 'package:news/core/theme/ligth_color.dart';
import 'package:news/features/home/view/NewsDetailsScreen.dart';
import 'package:news/features/home/controller/home_controller.dart';
import 'package:provider/provider.dart';

class TrendingNews extends StatelessWidget {
  const TrendingNews({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.pH350,
      child: Stack(
        children: [
          Image.asset(Assets.imagesBackgraoundHeader),
          Positioned.fill(
            top: 70,
            child: Column(
              children: [
                Text(
                  textAlign: TextAlign.center,
                  'NEWST',
                  style: TextStyle(
                    color: LightColor.primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: AppSizes.sp30,
                  ),
                ),
                SizedBox(height: AppSizes.h16),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSizes.w16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Trending News',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: AppSizes.sp16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'View all',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: AppSizes.sp16,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: AppSizes.h16),
                Consumer<HomeController>(
                  builder:
                      (
                        BuildContext context,
                        HomeController controller,
                        Widget? child,
                      ) {
                        switch (controller.everythingStatus) {
                          case RequestStatusEnum.loading:
                            return TrendingNewsShimmer();

                          case RequestStatusEnum.error:
                            return Center(
                              child: Text(
                                controller.errorMessage ?? 'An error occurred',
                              ),
                            );
                          case RequestStatusEnum.loaded:
                            return SizedBox(
                              height: AppSizes.h140,

                              child: ListView.separated(
                                padding: EdgeInsets.only(left: AppSizes.pW16),
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  final model =
                                      controller.newsEverythingList[index];
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) =>
                                               NewsDetailsScreen(model: model),
                                        ),
                                      );
                                    },
                                    child: SizedBox(
                                      width: AppSizes.h235,
                                      child: Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              AppSizes.r12,
                                            ),
                                            child: CustomCachedNetworkImage(
                                              cachedImageNetwork: controller
                                                  .newsEverythingList[index]
                                                  .urlToImage,
                                              height: AppSizes.h140,
                                              width: AppSizes.w240,
                                            ),
                                          ),
                                          Positioned.fill(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                  colors: [
                                                    Colors.black.withValues(
                                                      alpha: 0.5,
                                                    ),
                                                    Colors.black.withValues(
                                                      alpha: 0.7,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 12,
                                            left: 12,
                                            right: 12,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  maxLines: 2,
                                                  model.title,
                                                  style: TextStyle(
                                                    fontSize: AppSizes.sp14,
                                                    fontWeight: FontWeight.w700,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    color: Color(0xffFFFCFC),
                                                  ),
                                                ),
                                                SizedBox(height: AppSizes.h6),
                                                Row(
                                                  children: [
                                                    CustomNetworkAvatar(
                                                      imageUrl:
                                                          model.urlToImage,
                                                      radius: AppSizes.r10,
                                                      backgroundColor:
                                                          Colors.white24,
                                                      iconColor: Colors.white,
                                                    ),
                                                    SizedBox(
                                                      width: AppSizes.w6,
                                                    ),
                                                    Expanded(
                                                      child: Text(
                                                        model.author,
                                                        style: TextStyle(
                                                          fontSize:
                                                              AppSizes.sp12,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          color: Color(
                                                            0xffFFFCFC,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Text(
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: AppSizes.sp12,
                                                      ),
                                                      model.publishedAt
                                                          .formatDate(),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) =>
                                    SizedBox(width: AppSizes.w12),
                                itemCount: controller.newsEverythingList.length,
                              ),
                            );
                        }
                      },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
