import 'package:flutter/material.dart';

import '../browse.dart';
import '../movie.dart';
import '../detail.dart';
import '../login.dart';
import '../register.dart';
import '../splash.dart';


void main() => runApp(const NovaFlixApp());

class NovaFlixApp extends StatelessWidget {
  const NovaFlixApp({super.key});

  static const Color novaRed = Color(0xFFE50914);
  static const Color novaBlack = Color(0xFF141414);
  static const Color novaCard = Color(0xFF1F1F1F); // input/card surface
  static const Color novaGrey = Color(0xFFB3B3B3); // secondary text

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NovaFlix',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: novaBlack,
        primaryColor: novaRed,
        fontFamily: 'Roboto',

        // Matches the dark, borderless text fields shown in the
        // Sign In / Create Account screenshots.
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: novaCard,
          hintStyle: const TextStyle(color: novaGrey),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Color(0xFF333333)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Colors.white),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: novaRed),
          ),
        ),

        // Matches the solid red "Sign In" / "Register" buttons.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: novaRed,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ),

      // 1) Simple named routes (no arguments):
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/browse': (context) => const BrowseScreen(),
      },

      // 2) onGenerateRoute handles routes that need a typed argument:
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final movie = settings.arguments as Movie; // type-checked here
          return MaterialPageRoute(
            builder: (context) => DetailScreen(movie: movie),
            settings: settings,
          );
        }
        return null; // fall through for unknown routes
      },
    );
  }
}