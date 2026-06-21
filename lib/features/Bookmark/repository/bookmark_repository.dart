import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:news/core/constants/constants.dart';
import 'package:news/features/Bookmark/model/book_mark_model.dart';

class BookmarkRepository {
  BookmarkRepository.internal();
  static final BookmarkRepository _instance = BookmarkRepository.internal();
  factory BookmarkRepository() => _instance;

  Box<BookMarkModel>? _bookmarkBox;

  Box<BookMarkModel> get bookmarkBox {
    if (_bookmarkBox == null) {
      throw Exception(
        'Bookmark box is not initialized. Call init() before accessing the bookmark box.',
      );
    }
    return _bookmarkBox!;
  }

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(BookMarkModelAdapter().typeId)) {
      Hive.registerAdapter(BookMarkModelAdapter());
    }
    _bookmarkBox = await Hive.openBox<BookMarkModel>(Constants.bookmarkBox);
  }

  Future<void> addBookmark(BookMarkModel bookmark) async {
    await bookmarkBox.put(bookmark.url, bookmark);
  }

  Future<void> removeBookmark(String url) async {
    await bookmarkBox.delete(url);
  }

  List<BookMarkModel> getBookmarks() {
    return bookmarkBox.values.toList();
  }

  bool isBookmarked(String url) {
    return bookmarkBox.containsKey(url);
  }

  Future<void> clearAll() async {
    await bookmarkBox.clear();
  }
}
