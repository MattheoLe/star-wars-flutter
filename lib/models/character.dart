class Character {
  const Character({
    required this.name,
    required this.gender,
    required this.birthYear,
    required this.height,
  });

  final String name;
  final String gender;
  final String birthYear;
  final String height;

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      name: (json['name'] as String?) ?? 'Unknown',
      gender: (json['gender'] as String?) ?? 'Unknown',
      birthYear: (json['birth_year'] as String?) ?? 'Unknown',
      height: (json['height'] as String?) ?? 'Unknown',
    );
  }
}
