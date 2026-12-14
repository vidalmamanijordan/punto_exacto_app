import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/place_model.dart';
import '../../../directions/presentation/screens/navigation_screen.dart';
import '../../../favorites/presentation/providers/favorites_notifier.dart';

class PlaceResultCard extends ConsumerWidget {
  final PlaceModel place;

  const PlaceResultCard({super.key, required this.place});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesState = ref.watch(favoritesNotifierProvider);
    final isFavorite = favoritesState.isFavorite(place.id);

    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.place, size: 20),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    place.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    ref
                        .read(favoritesNotifierProvider.notifier)
                        .toggleFavorite(place.id);
                  },
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.redAccent : null,
                    size: 22,
                  ),
                ),
              ],
            ),
            if (place.building != null ||
                place.floor != null ||
                place.room != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  [
                    if (place.building != null) place.building,
                    if (place.floor != null) 'Piso ${place.floor}',
                    if (place.room != null) 'Sala ${place.room}',
                  ].join(' · '),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => NavigationScreen(
                        placeId: place.id,
                        placeName: place.name,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.directions_walk, size: 18),
                label: const Text('Iniciar recorrido'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
