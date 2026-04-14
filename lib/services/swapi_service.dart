import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/character.dart';
import '../models/film.dart';
import '../models/planet.dart';

class SwapiService {
  static const String _baseUrl = 'https://swapi.tech/api';

  Future<List<Film>> fetchFilms() async {
    final list = await _fetchList('films');
    final detailedItems = await _fetchDetails(list, maxItems: list.length);
    final films = detailedItems.map(Film.fromJson).toList();
    films.sort((a, b) {
      final aDate = DateTime.tryParse(a.releaseDate);
      final bDate = DateTime.tryParse(b.releaseDate);
      if (aDate == null && bDate == null) {
        return 0;
      }
      if (aDate == null) {
        return 1;
      }
      if (bDate == null) {
        return -1;
      }
      return aDate.compareTo(bDate);
    });
    return films;
  }

  Future<List<Planet>> fetchPlanets() async {
    final list = await _fetchList('planets');
    final detailedItems = await _fetchDetails(list, maxItems: 5);
    return detailedItems.map(Planet.fromJson).toList();
  }

  Future<List<Character>> fetchCharacters() async {
    final list = await _fetchList('people');
    final detailedItems = await _fetchDetails(list, maxItems: 10);
    return detailedItems.map(Character.fromJson).toList();
  }

  Future<List<dynamic>> _fetchList(String endpoint) async {
    final uri = Uri.parse('$_baseUrl/$endpoint?page=1&limit=20');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Erreur HTTP ${response.statusCode} sur $endpoint');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw Exception('Format de réponse invalide pour $endpoint');
    }

    final results = decoded['results'] ?? decoded['result'];
    if (results is! List<dynamic>) {
      throw Exception('Liste introuvable pour $endpoint');
    }

    return results;
  }

  Future<List<Map<String, dynamic>>> _fetchDetails(
    List<dynamic> listItems, {
    required int maxItems,
  }) async {
    final output = <Map<String, dynamic>>[];
    final safeItems = listItems.take(maxItems);

    for (final item in safeItems) {
      final itemMap = item is Map<String, dynamic> ? item : <String, dynamic>{};
      final embeddedProperties = itemMap['properties'];
      if (embeddedProperties is Map<String, dynamic>) {
        output.add(embeddedProperties);
        continue;
      }

      final url = (itemMap['url'] as String?) ?? '';
      if (url.isEmpty) {
        continue;
      }

      final details = await _fetchSingleDetails(url);
      if (details.isNotEmpty) {
        output.add(details);
      }
    }

    return output;
  }

  Future<Map<String, dynamic>> _fetchSingleDetails(String url) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      return <String, dynamic>{};
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      return <String, dynamic>{};
    }

    final result = decoded['result'];
    if (result is! Map<String, dynamic>) {
      return <String, dynamic>{};
    }

    final properties = result['properties'];
    if (properties is! Map<String, dynamic>) {
      return <String, dynamic>{};
    }

    return properties;
  }
}
