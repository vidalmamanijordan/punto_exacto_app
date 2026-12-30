import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/punto/brand.dart';
import '../../../../core/widgets/punto/lists.dart';
import '../../../../core/widgets/punto/punto_icons.dart';
import '../../../directions/presentation/screens/navigation_screen.dart';
import '../providers/favorites_notifier.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(favoritesNotifierProvider);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScreenHeader(title: 'Favoritos'),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () =>
                  ref.read(favoritesNotifierProvider.notifier).loadFavorites(),
              child: _buildBody(context, ref, state),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    FavoritesState state,
  ) {
    if (state.isLoading && state.favorites.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null && state.favorites.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(32),
        children: [
          EmptyState(
            title: 'No se pudieron cargar tus favoritos',
            message: state.errorMessage!,
            actionLabel: 'Reintentar',
            actionIcon: PuntoIcons.reuse,
            onAction: () =>
                ref.read(favoritesNotifierProvider.notifier).loadFavorites(),
          ),
        ],
      );
    }

    if (state.favorites.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(32),
        children: const [
          EmptyState(
            title: 'Guarda tus lugares frecuentes',
            message:
                'Toca el corazón de un lugar y lo tendrás aquí para iniciar el recorrido.',
            actionLabel: 'Buscar un lugar',
            actionIcon: PuntoIcons.search,
            onAction: null,
          ),
        ],
      );
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      itemCount: state.favorites.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final fav = state.favorites[index];
        final place = fav.place;
        final detail = [
          if (place.building != null) place.building!,
          if (place.floor != null) 'Piso ${place.floor}',
          if (place.room != null) 'Sala ${place.room}',
        ].join(' · ');

        return FavoriteCard(
          name: place.name,
          detail: detail.isNotEmpty ? detail : 'Lugar',
          onRemove: () => ref
              .read(favoritesNotifierProvider.notifier)
              .toggleFavorite(place.id),
          onStart: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => NavigationScreen(
                placeId: place.id,
                placeName: place.name,
              ),
            ),
          ),
        );
      },
    );
  }
}
