import 'package:flutter/foundation.dart';

import '../../data/models/my_book_model.dart';
import '../../data/services/book_service.dart';

class GetBookDataController extends ChangeNotifier {
  final BookService _bookService;

  GetBookDataController({required BookService bookService})
    : _bookService = bookService;
  List<MyBookModel> _myBooks = <MyBookModel>[];

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _hasLoaded = false;
  bool get hasLoaded => _hasLoaded;

  String? _error;
  String? get error => _error;

  List<MyBookModel> get myBooks => List<MyBookModel>.unmodifiable(_myBooks);

  Future<bool> loadMyBooks({bool forceRefresh = false}) async {
    if (_isLoading) return false;
    if (_hasLoaded && !forceRefresh) {
      return true;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final List<Map<String, dynamic>> response = await _bookService
          .getMyBooks();

      _myBooks = response
          .map((Map<String, dynamic> json) => MyBookModel.fromJson(json))
          .toList();

      _hasLoaded = true;
      debugPrint("✅ Loaded ${_myBooks.length} books");
      return true;
    } catch (e) {
      _error = "Unable to load your books.";
      debugPrint("❎ Fetch books error: $e");
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearBooks() {
    _myBooks = <MyBookModel>[];
    _hasLoaded = false;
    _error = null;
    notifyListeners();
  }
}
