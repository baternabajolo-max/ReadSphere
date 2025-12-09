// ignore: unused_import
import 'dart:typed_data';

class Book {
  final String id;
  final String title;
  final String author;
  final String genre;
  final String description;
  final String coverImg; // Changed from coverImage and type to String
  final double rating;
  final String shelf; // Added shelf property
  bool isFavorite;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.description,
    required this.coverImg,
    this.rating = 0.0,
    this.shelf = 'None',
    this.isFavorite = false,
  });
}
