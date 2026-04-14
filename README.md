# Star Wars Flutter App

Mini application Flutter basee sur l'API SWAPI (`https://swapi.tech/api/`) pour un projet etudiant.

## Fonctionnalites

- Navigation par onglets: `Films`, `Planetes`, `Personnages`
- Recuperation des donnees avec HTTP (`package:http`)
- Gestion des etats: chargement, succes, erreur
- Carrousel de planetes avec images et description
- Tri des films par date de sortie (ordre chronologique)
- Barre de recherche (filtrage par debut de nom/titre)
- Theme visuel Star Wars (fond galactique, couleurs jaunes, logo)

## Architecture

```text
lib/
  main.dart
  models/
    film.dart
    planet.dart
    character.dart
  services/
    swapi_service.dart
  screens/
    home_page.dart
  widgets/
    film_card.dart
    planet_card.dart
    character_card.dart
    planet_carousel.dart
assets/
  images/
```

## Installation

Prerequis:
- Flutter SDK installe
- Chrome ou un autre device Flutter disponible

Commandes:

```bash
flutter pub get
flutter run -d chrome
```

## Lancement et debug

Pendant `flutter run`:
- `r` -> hot reload
- `R` -> hot restart
- `q` -> quitter

## API utilisee

- Base URL: `https://swapi.tech/api/`
- Endpoints utilises:
  - `/films`
  - `/planets`
  - `/people`

Le service fait aussi des appels complementaires de details quand necessaire.

## Assets utilises

- `assets/images/galaxy_bg.png`
- `assets/images/star_wars_logo.png`
- Images planetes:
  - `hoth.png`
  - `yavin_4.png`
  - `tatooine.png`
  - `alderaan.png`
  - `dagobah.png`

## Auteur

Projet realise pour un rendu de cours Flutter/Dart.
