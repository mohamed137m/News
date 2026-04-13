import 'package:flutter/material.dart';
import 'package:news/core/components/cached_network_image.dart';
import 'package:news/core/constants/app_sizes.dart';
import 'package:news/core/extension/date_time_extension.dart';
import 'package:news/features/home/models/news_article_model.dart';

class NewsDetailsScreen extends StatelessWidget {
  const NewsDetailsScreen({super.key, required this.model});
  final NewsArticleModel model;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(model.title)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CustomCachedNetworkImage(
                    cachedImageNetwork: model.urlToImage,
                    width: double.infinity,
                    height: 200,
                  ),
                ),
                Text(
                  model.title,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  ],
                ),

                SizedBox(height: 16),
                Text(model.description, style: TextStyle(fontSize: 16)),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
