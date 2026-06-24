import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mak_football/ui/screens/career/career_home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: FootballStreetLegendApp()));
}

class FootballStreetLegendApp extends StatelessWidget {
  const FootballStreetLegendApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF00A651);
    final darkScheme = ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: seed,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Football Street Legend',
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: darkScheme,
        scaffoldBackgroundColor: const Color(0xFF0B1020),
      ),
      home: const CareerHomeScreen(),
    );
  }
}
