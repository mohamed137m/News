import 'package:flutter/material.dart';
import 'package:news/core/data/remote/api_service.dart';
import 'package:news/core/repository/news_repository.dart';
import 'package:news/features/home/components/TopHeadLine.dart';
import 'package:news/features/home/components/categories_widgets.dart';
import 'package:news/features/home/components/trending_news.dart';
import 'package:news/features/home/controller/home_controller.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) =>
          HomeController(NewsRepository(ApiService())),
      child: Scaffold(
        body: CustomScrollView(
          slivers: const [
            SliverToBoxAdapter(child: TrendingNews()),
            SliverToBoxAdapter(child: CategoriesWidgets()),
            TopHeadLine(),
          ],
        ),
      ),
    );
  }
}
