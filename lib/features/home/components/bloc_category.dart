import 'package:flutter/material.dart';
import 'package:news/core/components/cached_network_image.dart';
import 'package:news/core/constants/app_sizes.dart';
import 'package:news/core/extension/date_time_extension.dart';
import 'package:news/features/home/models/news_article_model.dart';

class BlocCategory extends StatelessWidget {
  const BlocCategory({super.key, required this.model});

  final NewsArticleModel model;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: AppSizes.pW16),
      child: Column(
        children: [
          Text(
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            model.title,
            style: TextStyle(
              color: Color(0xff141414),
              fontSize: AppSizes.sp16,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: AppSizes.h6),
          Row(
            children: [
              CustomNetworkAvatar(
                imageUrl: model.urlToImage,
                radius: AppSizes.r10,
              ),
              SizedBox(width: AppSizes.w6),
              Expanded(
                child: Text(
                  model.author.length > 10
                      ? model.author.substring(0, 10)
                      : model.author,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    overflow: TextOverflow.ellipsis,
                    color: Color(0xff141414),
                  ),
                ),
              ),
              SizedBox(width: AppSizes.w6),
              Expanded(
                child: Text(
                  style: TextStyle(
                    color: Color(0xff141414),
                    fontSize: AppSizes.sp12,
                  ),
                  model.publishedAt.formatDate(),
                ),
              ),
              IconButton(onPressed: () {}, icon: Icon(Icons.bookmark_outline)),
            ],
          ),
        ],
      ),
    );
  }
}
