import 'package:flutter/material.dart';
import '../main.dart';
import '../movie.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  int _currentIndex = 0;

  // Switching tabs is NOT routing — it's just changing which child
  // IndexedStack shows. All five tabs stay alive in memory, so their
  // scroll positions are preserved. No Navigator call here.
  late final List<Widget> _tabs = [
    const _HomeTab(),
    const _PlaceholderTab(icon: Icons.search, label: 'Search'),
    const _PlaceholderTab(icon: Icons.upcoming, label: 'Coming Soon'),
    const _PlaceholderTab(icon: Icons.download, label: 'Downloads'),
    const _PlaceholderTab(icon: Icons.person, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: NovaFlixApp.novaBlack,
        selectedItemColor: Colors.white,
        unselectedItemColor: const Color(0xFF808080),
        onTap: (index) => setState(() => _currentIndex = index), // NO Navigator!
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
              icon: Icon(Icons.upcoming), label: 'Coming Soon'),
          BottomNavigationBarItem(
              icon: Icon(Icons.download), label: 'Downloads'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HOME TAB — hero banner + horizontal poster rails.
// NOTE: the lab guide describes this tab in prose and shows it in a
// screenshot, but doesn't print its full widget code, so the layout
// below is reconstructed to match that screenshot as closely as
// possible (hero banner, Play/+My List buttons, two poster rails,
// sign-out icon in the app bar).
// ─────────────────────────────────────────────
class _HomeTab extends StatelessWidget {
  const _HomeTab();

  void _openDetail(BuildContext context, Movie movie) {
    Navigator.pushNamed(context, '/detail', arguments: movie);
  }

  void _signOut(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NovaFlixApp.novaBlack,
      appBar: AppBar(
        backgroundColor: NovaFlixApp.novaBlack,
        elevation: 0,
        title: const Text(
          'NOVAFLIX',
          style: TextStyle(
            color: NovaFlixApp.novaRed,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 1,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Sign out',
            onPressed: () => _signOut(context),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF8E44AD),
              child: Text('M', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── HERO BANNER ──
            GestureDetector(
              onTap: () => _openDetail(context, featuredMovie),
              child: Container(
                height: 320,
                width: double.infinity,
                color: featuredMovie.color,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      featuredMovie.title.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      featuredMovie.genre,
                      style: const TextStyle(color: Color(0xFFCCCCCC)),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => _openDetail(context, featuredMovie),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                          ),
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Play'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Added to My List')),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3A3A3A),
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.add),
                          label: const Text('My List'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── POSTER RAILS, one per Category ──
            for (final category in catalogue) ...[
              _PosterRail(
                category: category,
                onTapMovie: (movie) => _openDetail(context, movie),
              ),
              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    );
  }
}

class _PosterRail extends StatelessWidget {
  final Category category;
  final void Function(Movie movie) onTapMovie;

  const _PosterRail({required this.category, required this.onTapMovie});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            category.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: category.movies.length,
            itemBuilder: (context, index) {
              final movie = category.movies[index];
              return GestureDetector(
                onTap: () => onTapMovie(movie),
                child: Container(
                  width: 100,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: movie.color,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Text(
                            movie.title.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                      const Positioned(
                        left: 8,
                        bottom: 8,
                        child: Text(
                          'NOVAFLIX',
                          style: TextStyle(
                            color: Color(0xFFDDDDDD),
                            fontSize: 8,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Placeholder for the other four tabs (Search, Coming Soon,
// Downloads, Profile). The lab guide doesn't specify their content
// beyond "implement the rest as you see fit" via the exercises
// section, so these are simple icon + label placeholders.
// ─────────────────────────────────────────────
class _PlaceholderTab extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PlaceholderTab({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NovaFlixApp.novaBlack,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: const Color(0xFF555555)),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(color: Color(0xFF808080), fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}