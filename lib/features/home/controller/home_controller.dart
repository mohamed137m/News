import 'package:flutter/material.dart';
import 'package:news/core/data/remote/api_service.dart';
import 'package:news/core/enums/request_status_enum.dart';
import 'package:news/features/home/models/news_article_model.dart';
import 'package:news/core/repository/news_repository.dart';

import '../../../core/mixin/safenotifay.dart';

class HomeController extends ChangeNotifier with Safenotifay {
  List<NewsArticleModel> newsTopHeadlinesList = [];
  List<NewsArticleModel> newsEverythingList = [];
  RequestStatusEnum everythingStatus = RequestStatusEnum.loading;
  RequestStatusEnum newsTopHeadlinesStatus = RequestStatusEnum.loading;
  String? categoriesSelected;
  String? errorMessage;
  ApiService apiService = ApiService();
  bool isSelected = false;
  BaseNewsRepository newsRepository;
  HomeController(this.newsRepository) {
    cellTopHeadlines();
    cellEverything();
  }
  void cellTopHeadlines({String? category}) async {
    try {
      newsTopHeadlinesStatus = RequestStatusEnum.loading;
      notify();
      errorMessage = null;
      newsTopHeadlinesList = await newsRepository.cellTopHeadlines(
        categoriesSelected: categoriesSelected,
      );
      newsTopHeadlinesStatus = RequestStatusEnum.loaded;
      errorMessage = null;
    } catch (e) {
      newsTopHeadlinesStatus = RequestStatusEnum.error;
      errorMessage = e.toString();
    }
    notify();
  }

  void cellEverything() async {
    try {
      everythingStatus = RequestStatusEnum.loading;
      notify();
      errorMessage = null;
      newsEverythingList = await newsRepository.cellEverything();
      everythingStatus = RequestStatusEnum.loaded;
      errorMessage = null;
    } catch (e) {
      everythingStatus = RequestStatusEnum.error;
      errorMessage = e.toString();
    }
    notify();
  }

  void updateCategoriesSelected(String category) {
    categoriesSelected = category;
    cellTopHeadlines(category: categoriesSelected);
    notify();
  }
}
