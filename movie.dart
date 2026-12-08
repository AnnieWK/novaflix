import 'package:flutter/material.dart';

class Movie {
  final String title;
  final String genre;
  final int year;
  final String maturity; // e.g. "PG-13"
  final String duration; // e.g. "1h 58m"
  final int matchPercent; // e.g. 98 -> "98% Match"
  final String description;
  final String cast;
  final Color color; // poster placeholder colour

  const Movie({
    required this.title,
    required this.genre,
    required this.year,
    required this.maturity,
    required this.duration,
    required this.matchPercent,
    required this.description,
    required this.cast,
    required this.color,
  });
}

class Category {
  final String name;
  final List<Movie> movies;
  const Category({required this.name, required this.movies});
}

// ─────────────────────────────────────────────
// Featured title for the Browse screen hero banner.
// ─────────────────────────────────────────────
const Movie featuredMovie = Movie(
  title: 'Shadow Protocol',
  genre: 'Thriller \u00B7 Action \u00B7 Suspense',
  year: 2024,
  maturity: '15+',
  duration: '2h 04m',
  matchPercent: 96,
  description: 'A disavowed agent has 24 hours to stop a rogue '
      'protocol from exposing every undercover operative on the '
      'continent — starting with herself.',
  cast: 'A. Mensah, K. Asante, E. Boateng',
  color: Color(0xFF3B5A82), // matches the blue hero banner in the brief
);

// ─────────────────────────────────────────────
// Catalogue — two rows of four titles, matching the poster colours
// and names shown in the lab guide's screenshots. The two posters
// cut off at the right edge of the screenshot ("RIP…" and "ORB…")
// aren't fully visible, so their full titles/colours below are
// reasonable completions, not transcribed from the image — swap
// them for the real ones if your guide's zip has different data.
// ─────────────────────────────────────────────
const List<Category> catalogue = [
  Category(
    name: 'Trending Now',
    movies: [
      Movie(
        title: 'Titan',
        genre: 'Sci-Fi Action',
        year: 2023,
        maturity: '15+',
        duration: '2h 11m',
        matchPercent: 94,
        description: 'When a mining colony on a rogue moon goes dark, '
            'a salvage crew discovers the silence was never an accident.',
        cast: 'D. Owusu, F. Aidoo, S. Kuma',
        color: Color(0xFF6A3FA0),
      ),
      Movie(
        title: 'Echo',
        genre: 'Sci-Fi Thriller',
        year: 2024,
        maturity: 'PG-13',
        duration: '1h 58m',
        matchPercent: 98,
        description: 'When a signal from deep space repeats a single '
            'name, a young engineer races to decode it before the world '
            'does — and uncovers a truth about her own past.',
        cast: 'A. Mensah, K. Asante, E. Boateng',
        color: Color(0xFF1B7A6E),
      ),
      Movie(
        title: 'Nova',
        genre: 'Drama \u00B7 Romance',
        year: 2022,
        maturity: '12+',
        duration: '1h 47m',
        matchPercent: 91,
        description: 'Two rival astronomers race to name the same '
            'star — and find they may have more in common than data.',
        cast: 'P. Antwi, R. Mensimah',
        color: Color(0xFF9C3A56),
      ),
      Movie(
        title: 'Ripcord',
        genre: 'Action \u00B7 Heist',
        year: 2023,
        maturity: '15+',
        duration: '2h 02m',
        matchPercent: 89,
        description: 'A retired skydiving instructor is pulled into '
            'one last job: stealing evidence mid-freefall.',
        cast: 'J. Boadi, L. Tetteh',
        color: Color(0xFF35588A),
      ),
    ],
  ),
  Category(
    name: 'Popular on NovaFlix',
    movies: [
      Movie(
        title: 'Volt',
        genre: 'Biography \u00B7 Drama',
        year: 2021,
        maturity: 'PG-13',
        duration: '1h 53m',
        matchPercent: 90,
        description: 'The true story of the engineer who lit up rural '
            'communities one solar grid at a time.',
        cast: 'K. Owusu-Ansah',
        color: Color(0xFFA47628),
      ),
      Movie(
        title: 'Kairos',
        genre: 'Sci-Fi \u00B7 Drama',
        year: 2024,
        maturity: '15+',
        duration: '2h 09m',
        matchPercent: 95,
        description: 'Given the chance to relive one decision, a '
            'surgeon learns that time always collects its debt.',
        cast: 'N. Adjei, T. Frimpong',
        color: Color(0xFF2E7D4F),
      ),
      Movie(
        title: 'Zenith',
        genre: 'Sports Drama',
        year: 2023,
        maturity: 'PG-13',
        duration: '1h 56m',
        matchPercent: 93,
        description: 'An underdog athletics team chases a national '
            'title nobody outside their hometown believes they deserve.',
        cast: 'M. Darko, B. Sarpong',
        color: Color(0xFF7A2F6E),
      ),
      Movie(
        title: 'Orbital',
        genre: 'Sci-Fi \u00B7 Survival',
        year: 2022,
        maturity: '15+',
        duration: '2h 00m',
        matchPercent: 88,
        description: 'A space-station crew has six hours of oxygen '
            'and one impossible choice about who gets the seat home.',
        cast: 'Q. Nyarko, V. Asiedu',
        color: Color(0xFF2F5C8A),
      ),
    ],
  ),
];