import 'package:flutter/material.dart';
import 'package:news/core/mixin/safenotifay.dart';
import 'package:news/features/Bookmark/repository/bookmark_repository.dart';
import 'package:news/features/home/models/news_article_model.dart';

class BookmarkController extends ChangeNotifier with Safenotifay {
  final BookmarkRepository _repository = BookmarkRepository();
  List<NewsArticleModel> bookmarks = [];

  BookmarkController() {
    getBookmarks();
  }

  void getBookmarks() {
    bookmarks = _repository.getBookmarks();
    notify();
  }

  void toggleBookmark(NewsArticleModel article) async {
    if (_repository.isBookmarked(article.url)) {
      await _repository.removeBookmark(article.url);
    } else {
      await _repository.addBookmark(article);
    }
    getBookmarks();
  }

  bool isBookmarked(String url) {
    return _repository.isBookmarked(url);
  }
}
