class Movie {
  final int id;
  final String title;
  final String posterUrl;
  final String backdropUrl;
  final String description;
  final String genre;
  final double rating;
  final String director;
  final String screenplay;
  final String production;
  final List<String> cast;
  final String duration;

  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.backdropUrl,
    required this.description,
    required this.genre,
    required this.rating,
    required this.director,
    required this.screenplay,
    required this.production,
    required this.cast,
    required this.duration,
  });
}
