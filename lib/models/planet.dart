class Planet {
  const Planet({
    required this.name,
    required this.climate,
    required this.population,
    required this.terrain,
  });

  final String name;
  final String climate;
  final String population;
  final String terrain;

  factory Planet.fromJson(Map<String, dynamic> json) {
    return Planet(
      name: (json['name'] as String?) ?? 'Unknown',
      climate: (json['climate'] as String?) ?? 'Unknown',
      population: (json['population'] as String?) ?? 'Unknown',
      terrain: (json['terrain'] as String?) ?? 'Unknown',
    );
  }
}
