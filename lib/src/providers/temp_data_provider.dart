
import 'package:flutter/material.dart';
import '../models/book.dart';

class TempDataProvider with ChangeNotifier {
  List<Book> _books = [];
  List<Book> _shelf = [];
  String? _profileBio;
  String? _profilePicturePath;
  String? _profileBackgroundPath;
  List<String> _favoriteGenres = [];

  List<Book> get books => _books;
  List<Book> get shelf => _shelf;
  String? get profileBio => _profileBio;
  String? get profilePicturePath => _profilePicturePath;
  String? get profileBackgroundPath => _profileBackgroundPath;
  List<String> get favoriteGenres => _favoriteGenres;

  void addBook(Book book) {
    _books.add(book);
    notifyListeners();
  }

  void toggleFavorite(Book book) {
    book.isFavorite = !book.isFavorite;
    notifyListeners();
  }

  void updateProfile({
    String? bio,
    String? picturePath,
    String? backgroundPath,
    List<String>? genres,
  }) {
    _profileBio = bio ?? _profileBio;
    _profilePicturePath = picturePath ?? _profilePicturePath;
    _profileBackgroundPath = backgroundPath ?? _profileBackgroundPath;
    _favoriteGenres = genres ?? _favoriteGenres;
    notifyListeners();
  }

  void clearTempData() {
    _books = [];
    _shelf = [];
    _profileBio = null;
    _profilePicturePath = null;
    _profileBackgroundPath = null;
    _favoriteGenres = [];
    notifyListeners();
  }
}
