import 'package:flutter/material.dart';
import '../movie.dart';

class DetailScreen extends StatelessWidget {
  final Movie movie; // <- received via constructor
  const DetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: const Color(0xFF141414),
            // back arrow here auto-calls Navigator.pop(context)
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: movie.color,
                child: Center(
                  child: Text(
                    movie.title.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title,
                      style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 6),
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 14),
                      children: [
                        TextSpan(
                          text: '${movie.matchPercent}% Match  ',
                          style: const TextStyle(
                            color: Color(0xFF46D369),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: '\u00B7  ${movie.year}  \u00B7  '
                              '${movie.maturity}  \u00B7  ${movie.duration}  '
                              '\u00B7  HD',
                          style: const TextStyle(color: Color(0xFFB3B3B3)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── PLAY BUTTON ──
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Playing ${movie.title}')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Play',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // ── DOWNLOAD BUTTON ──
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content:
                                  Text('Downloading ${movie.title}\u2026')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2A2A2A),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      icon: const Icon(Icons.arrow_downward),
                      label: const Text('Download',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── DESCRIPTION ──
                  Text(
                    movie.description,
                    style:
                        const TextStyle(color: Colors.white, fontSize: 15, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Cast: ${movie.cast}',
                    style: const TextStyle(color: Color(0xFF808080), fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Genre: ${movie.genre}',
                    style: const TextStyle(color: Color(0xFF808080), fontSize: 13),
                  ),
                  const SizedBox(height: 24),

                  // ── MY LIST / RATE / SHARE ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _IconLabel(icon: Icons.add, label: 'My List'),
                      _IconLabel(icon: Icons.star_border, label: 'Rate'),
                      _IconLabel(icon: Icons.share_outlined, label: 'Share'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const _IconLabel({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Color(0xFFB3B3B3), fontSize: 12)),
      ],
    );
  }
}