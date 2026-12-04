import 'dart:convert';

class CatalogItem {
  CatalogItem({
    required this.id,
    required this.tmdbId,
    required this.type,
    required this.title,
    required this.overview,
    required this.year,
    required this.voteAverage,
    required this.posterPath,
    required this.backdropPath,
    required this.genres,
    required this.originalLanguage,
    required this.raw,
  });

  final String id;
  final String tmdbId;
  final String type;
  final String title;
  final String overview;
  final String year;
  final double? voteAverage;
  final String posterPath;
  final String backdropPath;
  final List<String> genres;
  final String originalLanguage;
  final Map<String, dynamic> raw;

  factory CatalogItem.fromJson(Map<String, dynamic> json) {
    String value(dynamic v) => v?.toString() ?? '';
    final mediaType = value(json['media_type'] ?? json['type']).toLowerCase();
    final date = value(json['release_date'] ?? json['first_air_date'] ?? json['year']);
    final rating = double.tryParse(value(json['vote_average'] ?? json['rating']));
    return CatalogItem(
      id: value(json['id'] ?? json['imdb_id'] ?? json['tmdb_id'] ?? json['moviedb_id']),
      tmdbId: value(json['tmdb_id'] ?? json['moviedb_id'] ?? json['id']),
      type: mediaType == 'tv' || mediaType == 'series' || value(json['first_air_date']).isNotEmpty ? 'series' : 'movie',
      title: value(json['title'] ?? json['name'] ?? 'Untitled'),
      overview: value(json['overview'] ?? json['description']),
      year: date.isEmpty ? '' : date.split('-').first,
      voteAverage: rating != null && rating > 0 ? rating : null,
      posterPath: value(json['poster_path'] ?? json['poster'] ?? json['image']),
      backdropPath: value(json['backdrop_path'] ?? json['backdrop']),
      genres: const <String>[],
      originalLanguage: value(json['original_language']),
      raw: json,
    );
  }

  Map<String, dynamic> toJson() => jsonDecode(jsonEncode(raw));
}
