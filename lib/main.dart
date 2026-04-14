import 'package:flutter/material.dart';

import 'screens/home_page.dart';

void main() {
  runApp(const StarWarsApp());
}

class StarWarsApp extends StatelessWidget {
  const StarWarsApp({super.key});

  @override
  Widget build(BuildContext context) {
    const starWarsYellow = Color(0xFFFFD54F);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Star Wars App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B132B),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: starWarsYellow,
          elevation: 0,
          centerTitle: true,
        ),
        tabBarTheme: const TabBarThemeData(
          labelColor: starWarsYellow,
          unselectedLabelColor: Color(0xB3FFD54F),
          indicatorColor: starWarsYellow,
        ),
        iconTheme: const IconThemeData(color: starWarsYellow),
        textTheme: ThemeData.dark().textTheme.apply(
              bodyColor: starWarsYellow,
              displayColor: starWarsYellow,
            ),
      ),
      home: const HomePage(),
    );
  }
}
