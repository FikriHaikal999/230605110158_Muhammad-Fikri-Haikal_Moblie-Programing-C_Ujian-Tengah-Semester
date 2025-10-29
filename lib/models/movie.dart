// lib/models/movie.dart
class Movie {
  final String id;
  final String title;
  final String genre;
  final String year;
  final String poster;
  final String description;
  final Map<String, dynamic> details;

  Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.year,
    required this.poster,
    required this.description,
    required this.details,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      genre: json['genre'] ?? '',
      year: json['year'] ?? '',
      poster: json['poster'] ?? '',
      description: json['description'] ?? '',
      details: Map<String, dynamic>.from(json['details'] ?? {}),
    );
  }
}
