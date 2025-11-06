class CastMember {
  final String name;
  final String avatarUrl;

  const CastMember({required this.name, required this.avatarUrl});
}

class TrailerInfo {
  final String title;
  final String thumbnailUrl;
  final String videoUrl;

  const TrailerInfo({
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
  });
}

class Movie {
  final String id;
  final String title;
  final int year;
  final int durationMinutes;
  final String director;
  final List<String> genres;
  final double rating; // 0-5
  final String posterUrl;
  final String backdropUrl;
  final String imdbUrl;
  final String plot;
  final List<CastMember> cast;
  final List<TrailerInfo> trailers;
  final List<int> availableDays; // días del mes disponibles para consultar/filtrar

  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.durationMinutes,
    required this.director,
    required this.genres,
    required this.rating,
    required this.posterUrl,
    required this.backdropUrl,
    required this.imdbUrl,
    required this.plot,
    required this.cast,
    required this.trailers,
    required this.availableDays,
  });
}