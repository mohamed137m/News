import 'package:flutter/cupertino.dart';
import 'package:news/core/mixin/safenotifay.dart';

import '../../core/enums/request_status_enum.dart';
import '../../core/repository/news_repository.dart';
import '../home/models/news_article_model.dart';

class SearchScreenController extends ChangeNotifier with Safenotifay {
  SearchScreenController(this.newsRepository);
  RequestStatusEnum everythingStatus = RequestStatusEnum.loading;
  TextEditingController textEditingController = TextEditingController();
  String? errorMessage;
  List<NewsArticleModel> newsEverythingList = [];
  final BaseNewsRepository newsRepository;
  void cellEverything() async {
    try {
      everythingStatus = RequestStatusEnum.loading;
      errorMessage = null;
      newsEverythingList = await newsRepository.cellEverything(q: textEditingController.text);
      everythingStatus = RequestStatusEnum.loaded;
      errorMessage = null;
    } catch (e) {
      everythingStatus = RequestStatusEnum.loaded;
      everythingStatus = RequestStatusEnum.error;
    }
    notify();
  }
}