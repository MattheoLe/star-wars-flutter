import 'package:flutter/material.dart';

import '../models/planet.dart';

class PlanetCarousel extends StatefulWidget {
  const PlanetCarousel({super.key, required this.planets});

  final List<Planet> planets;

  @override
  State<PlanetCarousel> createState() => _PlanetCarouselState();
}

class _PlanetCarouselState extends State<PlanetCarousel> {
  final PageController _controller = PageController(viewportFraction: 0.84);
  int _currentIndex = 0;

  static const Map<String, String> _planetImages = {
    'hoth': 'assets/images/hoth.png',
    'yavin iv': 'assets/images/yavin_4.png',
    'tatooine': 'assets/images/tatooine.png',
    'alderaan': 'assets/images/alderaan.png',
    'dagobah': 'assets/images/dagobah.png',
  };

  static const List<String> _fallbackImages = [
    'assets/images/hoth.png',
    'assets/images/yavin_4.png',
    'assets/images/tatooine.png',
    'assets/images/alderaan.png',
    'assets/images/dagobah.png',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        SizedBox(
          height: 280,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.planets.length,
            onPageChanged: (value) => setState(() => _currentIndex = value),
            itemBuilder: (context, index) {
              final planet = widget.planets[index];
              return _PlanetImageCard(
                planet: planet,
                imagePath: _imageForPlanet(planet.name, index),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          children: List.generate(widget.planets.length, (index) {
            final isActive = index == _currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: isActive ? 18 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isActive ? Colors.yellow.shade300 : Colors.white30,
                borderRadius: BorderRadius.circular(999),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),
        if (widget.planets.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: _PlanetDescription(planet: widget.planets[_currentIndex]),
          ),
      ],
    );
  }

  String _imageForPlanet(String name, int index) {
    final key = name.toLowerCase().trim();
    return _planetImages[key] ?? _fallbackImages[index % _fallbackImages.length];
  }
}

class _PlanetImageCard extends StatelessWidget {
  const _PlanetImageCard({required this.planet, required this.imagePath});

  final Planet planet;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Colors.black.withValues(alpha: 0.45),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(imagePath, fit: BoxFit.cover),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.1),
                    Colors.black.withValues(alpha: 0.68),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: Text(
                planet.name,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.yellow.shade200,
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanetDescription extends StatelessWidget {
  const _PlanetDescription({required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    final description =
        '${planet.name} a un climat ${planet.climate}, un terrain ${planet.terrain} '
        'et une population estimee a ${planet.population}.';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.52),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.yellow.shade700.withValues(alpha: 0.5)),
      ),
      child: Text(
        description,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.yellow.shade100,
              height: 1.45,
            ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
