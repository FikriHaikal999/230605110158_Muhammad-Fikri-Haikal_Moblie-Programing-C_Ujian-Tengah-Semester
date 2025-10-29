// lib/services/data_service.dart
import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/movie.dart';

class DataService {
  Future<List<Movie>> loadMovies() async {
    final data = await rootBundle.loadString('assets/data/movies.json');
    final List list = json.decode(data);
    return list.map((e) => Movie.fromJson(e)).toList();
  }
}
