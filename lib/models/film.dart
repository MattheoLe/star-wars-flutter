class Film {
  const Film({
    required this.title,
    required this.episodeId,
    required this.director,
    required this.releaseDate,
    required this.openingCrawl,
  });

  final String title;
  final int episodeId;
  final String director;
  final String releaseDate;
  final String openingCrawl;

  factory Film.fromJson(Map<String, dynamic> json) {
    return Film(
      title: (json['title'] as String?) ?? 'Unknown',
      episodeId: _toInt(json['episode_id']),
      director: (json['director'] as String?) ?? 'Unknown',
      releaseDate: (json['release_date'] as String?) ?? 'Unknown',
      openingCrawl: (json['opening_crawl'] as String?) ?? 'Unknown',
    );
  }

  static int _toInt(dynamic value) {
    if (value is int) {
      return value;
    }
    if (value is String) {
      return int.tryParse(value) ?? 0;
    }
    return 0;
  }
}
