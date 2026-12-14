import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../ai_chat/presentation/widgets/place_result_card.dart';
import '../providers/favorites_notifier.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesState = ref.watch(favoritesNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mis Favoritos')),
      body: RefreshIndicator(
        onRefresh: () =>
            ref.read(favoritesNotifierProvider.notifier).loadFavorites(),
        child: _buildBody(context, favoritesState),
      ),
    );
  }

  Widget _buildBody(BuildContext context, FavoritesState state) {
    if (state.isLoading && state.favorites.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null && state.favorites.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(state.errorMessage!, textAlign: TextAlign.center),
        ),
      );
    }

    if (state.favorites.isEmpty) {
      return ListView(
        // ListView (no solo Center) para que el RefreshIndicator
        // funcione con "pull to refresh" incluso sin contenido.
        children: const [
          Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              children: [
                Icon(Icons.favorite_border, size: 48, color: Colors.grey),
                SizedBox(height: 12),
                Text(
                  'Todavía no tienes lugares favoritos.\n'
                  'Marca uno desde el chat tocando el corazón.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      itemCount: state.favorites.length,
      itemBuilder: (context, index) {
        final favorite = state.favorites[index];
        return PlaceResultCard(place: favorite.place);
      },
    );
  }
}
