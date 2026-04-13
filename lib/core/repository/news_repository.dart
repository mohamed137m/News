import 'package:news/core/data/remote/api_config.dart';
import 'package:news/core/data/remote/api_service.dart';
import 'package:news/features/home/models/news_article_model.dart';

abstract class BaseNewsRepository {
  Future<List<NewsArticleModel>> cellTopHeadlines({
    String? categoriesSelected = "general",
  });
  Future<List<NewsArticleModel>> cellEverything({String? q = "news"});
}

class NewsRepository extends BaseNewsRepository {
  final BaseApiServices apiService;

  NewsRepository(this.apiService);
  @override
  Future<List<NewsArticleModel>> cellTopHeadlines({
    String? categoriesSelected = "general",
  }) async {
    Map<String, dynamic> result = await apiService.get(
      ApiConfig.topHeadlines,
      prams: {'country': 'us', 'category': categoriesSelected},
    );
    return (result['articles'] as List)
        .map((e) => NewsArticleModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<NewsArticleModel>> cellEverything({String? q = "news"}) async {
    Map<String, dynamic> result = await apiService.get(
      ApiConfig.everything,
      prams: {'language': 'en', 'q': q},
    );
    return (result['articles'] as List)
        .map((e) => NewsArticleModel.fromJson(e))
        .toList();
  }
}
