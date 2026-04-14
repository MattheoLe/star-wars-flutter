import 'package:flutter/material.dart';

import '../models/character.dart';
import '../models/film.dart';
import '../models/planet.dart';
import '../services/swapi_service.dart';
import '../widgets/character_card.dart';
import '../widgets/film_card.dart';
import '../widgets/planet_carousel.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  final SwapiService _swapiService = SwapiService();
  final TextEditingController _searchController = TextEditingController();

  late final TabController _tabController;

  late Future<List<Film>> _filmsFuture;
  late Future<List<Planet>> _planetsFuture;
  late Future<List<Character>> _charactersFuture;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  void _loadData() {
    _filmsFuture = _swapiService.fetchFilms();
    _planetsFuture = _swapiService.fetchPlanets();
    _charactersFuture = _swapiService.fetchCharacters();
  }

  void _retryAll() {
    setState(_loadData);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black.withValues(alpha: 0.75),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/star_wars_logo.png',
              height: 34,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.star),
            ),
            const SizedBox(width: 10),
            const Text(
              'Explorer',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorWeight: 3,
          tabs: const [
            Tab(icon: Icon(Icons.movie), text: 'Films'),
            Tab(icon: Icon(Icons.public), text: 'Planetes'),
            Tab(icon: Icon(Icons.people), text: 'Personnages'),
          ],
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/galaxy_bg.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(color: Colors.black),
          ),
          Container(color: Colors.black.withValues(alpha: 0.55)),
          TabBarView(
            controller: _tabController,
            children: [
              _buildFilmsTab(),
              _buildPlanetsTab(),
              _buildCharactersTab(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilmsTab() {
    return FutureBuilder<List<Film>>(
      future: _filmsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Column(
            children: [
              _SearchBar(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
              ),
              const Expanded(child: Center(child: CircularProgressIndicator())),
            ],
          );
        }

        if (snapshot.hasError) {
          return Column(
            children: [
              _SearchBar(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
              ),
              Expanded(child: _ErrorState(onRetry: _retryAll)),
            ],
          );
        }

        final films = _filterFilms(snapshot.data ?? []);
        return Column(
          children: [
            _SearchBar(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
            ),
            Expanded(
              child: films.isEmpty
                  ? const _EmptyState(message: 'Aucun film trouve.')
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(8, 12, 8, 20),
                      itemCount: films.length,
                      itemBuilder: (context, index) {
                        return FilmCard(film: films[index]);
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPlanetsTab() {
    return FutureBuilder<List<Planet>>(
      future: _planetsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Column(
            children: [
              _SearchBar(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
              ),
              const Expanded(child: Center(child: CircularProgressIndicator())),
            ],
          );
        }

        if (snapshot.hasError) {
          return Column(
            children: [
              _SearchBar(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
              ),
              Expanded(child: _ErrorState(onRetry: _retryAll)),
            ],
          );
        }

        final planets = _filterPlanets(snapshot.data ?? []);
        return Column(
          children: [
            _SearchBar(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
            ),
            Expanded(
              child: planets.isEmpty
                  ? const _EmptyState(message: 'Aucune planete trouvee.')
                  : PlanetCarousel(planets: planets),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCharactersTab() {
    return FutureBuilder<List<Character>>(
      future: _charactersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Column(
            children: [
              _SearchBar(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
              ),
              const Expanded(child: Center(child: CircularProgressIndicator())),
            ],
          );
        }

        if (snapshot.hasError) {
          return Column(
            children: [
              _SearchBar(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
              ),
              Expanded(child: _ErrorState(onRetry: _retryAll)),
            ],
          );
        }

        final characters = _filterCharacters(snapshot.data ?? []);
        return Column(
          children: [
            _SearchBar(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
            ),
            Expanded(
              child: characters.isEmpty
                  ? const _EmptyState(message: 'Aucun personnage trouve.')
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(8, 12, 8, 20),
                      itemCount: characters.length,
                      itemBuilder: (context, index) {
                        return CharacterCard(character: characters[index]);
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  List<Film> _filterFilms(List<Film> items) {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      return items;
    }
    return items.where((film) {
      return film.title.toLowerCase().startsWith(query);
    }).toList();
  }

  List<Planet> _filterPlanets(List<Planet> items) {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      return items;
    }
    return items.where((planet) {
      return planet.name.toLowerCase().startsWith(query);
    }).toList();
  }

  List<Character> _filterCharacters(List<Character> items) {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) {
      return items;
    }
    return items.where((character) {
      return character.name.toLowerCase().startsWith(query);
    }).toList();
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Une erreur est survenue lors du chargement des donnees.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Reessayer'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message));
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Rechercher par debut de nom...',
          hintStyle: TextStyle(color: Colors.yellow.shade100.withValues(alpha: 0.8)),
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.black.withValues(alpha: 0.45),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.yellow.shade700.withValues(alpha: 0.6)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.yellow.shade700.withValues(alpha: 0.6)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.yellow.shade300, width: 1.5),
          ),
        ),
      ),
    );
  }
}
