import 'package:flutter/material.dart';
import '../models.dart';
import '../sample_data.dart';
import 'movie_detail_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import '../ui/responsive.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  int _selectedDay = 16; // Día activo inicial (como en el diseño)

  List<Movie> get _filtered {
    final q = _searchCtrl.text.trim().toLowerCase();
    return kMovies.where((m) {
      final matchesQuery = q.isEmpty || m.title.toLowerCase().contains(q);
      final matchesDay = m.availableDays.contains(_selectedDay);
      return matchesQuery && matchesDay;
    }).toList();
  }

  // Muestra la semana completa (7 días) según el diseño base
  List<int> get _days => [15, 16, 17, 18, 19, 20, 21];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardW = Responsive.cardWidth(context);
    final cardH = cardW * 1.45;
    final trailerW = Responsive.trailerWidth(context);
    final trailerH = Responsive.isMobile(context) ? 120.0 : 140.0;
    final dayW = Responsive.dayChipWidth(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: _SearchBar(controller: _searchCtrl, onChanged: (_) => setState(() {})),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text('Explore', style: theme.textTheme.titleLarge?.copyWith(fontSize: 28, fontWeight: FontWeight.w600)),
                  Text('Top Movies', style: theme.textTheme.titleLarge?.copyWith(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueGrey.shade900)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: Responsive.isMobile(context) ? 75 : 85,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, i) {
                  final d = _days[i];
                  final selected = d == _selectedDay;
                  return _DayChip(
                    dayNumber: d,
                    selected: selected,
                    onTap: () => setState(() => _selectedDay = d),
                    width: dayW,
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemCount: _days.length,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: cardH,
              child: _filtered.isEmpty
                  ? Center(
                      child: Text('Sin resultados', style: theme.textTheme.bodyLarge),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, i) {
                        final m = _filtered[i];
                        return _MovieCard(
                          movie: m,
                          width: cardW,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: m)),
                          ),
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(width: 16),
                      itemCount: _filtered.length,
                    ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text('Trailers', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.blueGrey.shade900)),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: trailerH,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, i) {
                  final allTrailers = _filtered.expand((m) => m.trailers).toList();
                  final t = allTrailers[i % allTrailers.length];
                  return _TrailerTile(trailer: t, width: trailerW, height: trailerH);
                },
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemCount: _filtered.isEmpty ? 0 : _filtered.expand((m) => m.trailers).length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  const _SearchBar({required this.controller, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: const InputDecoration(
                hintText: 'Search',
                border: InputBorder.none,
              ),
            ),
          ),
          const Icon(Icons.search, color: Colors.pink),
        ],
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  final int dayNumber;
  final bool selected;
  final VoidCallback onTap;
  final double? width;
  const _DayChip({required this.dayNumber, required this.selected, required this.onTap, this.width});

  @override
  Widget build(BuildContext context) {
    // Etiquetas de la semana completa basadas en el diseño de referencia
    final weekdayLabels = {
      15: 'Th',
      16: 'Fr',
      17: 'Sat',
      18: 'Sun',
      19: 'Mon',
      20: 'Tue',
      21: 'Wed',
    };
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? 70,
        decoration: BoxDecoration(
          color: selected ? Colors.pink : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(weekdayLabels[dayNumber] ?? '', style: TextStyle(color: selected ? Colors.white : Colors.grey.shade700)),
            const SizedBox(height: 6),
            Text('$dayNumber', style: TextStyle(color: selected ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

class _MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  final double? width;
  const _MovieCard({required this.movie, required this.onTap, this.width});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? 190,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.network(movie.posterUrl, fit: BoxFit.cover),
              ),
              Positioned(
                left: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(movie.rating.toStringAsFixed(1), style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _TrailerTile extends StatelessWidget {
  final TrailerInfo trailer;
  final double? width;
  final double? height;
  const _TrailerTile({required this.trailer, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final uri = Uri.parse(trailer.videoUrl);
        if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No se pudo abrir el trailer')));
        }
      },
      child: Container(
        width: width ?? 180,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              Positioned.fill(child: Image.network(trailer.thumbnailUrl, fit: BoxFit.cover)),
              Positioned(
                left: 8,
                bottom: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      const Icon(Icons.play_circle_fill, color: Colors.white),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          trailer.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}