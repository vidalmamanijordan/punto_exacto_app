import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/device/device_id_provider.dart';
import '../../data/models/favorite_model.dart';
import 'favorites_providers.dart';

class FavoritesState {
  final List<FavoriteModel> favorites;
  final bool isLoading;
  final String? errorMessage;

  const FavoritesState({
    this.favorites = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  bool isFavorite(int placeId) {
    return favorites.any((f) => f.place.id == placeId);
  }

  FavoritesState copyWith({
    List<FavoriteModel>? favorites,
    bool? isLoading,
    String? errorMessage,
  }) {
    return FavoritesState(
      favorites: favorites ?? this.favorites,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class FavoritesNotifier extends Notifier<FavoritesState> {
  @override
  FavoritesState build() {
    // Carga la lista apenas se crea el provider (primera vez
    // que algo lo observa), sin que cada pantalla tenga que
    // pedirlo explícitamente.
    Future.microtask(loadFavorites);
    return const FavoritesState(isLoading: true);
  }

  Future<void> loadFavorites() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final deviceId = await ref.read(deviceIdProvider.future);
      final favorites = await ref
          .read(favoritesRepositoryProvider)
          .getFavorites(deviceId);

      state = state.copyWith(favorites: favorites, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'No se pudieron cargar tus favoritos.',
      );
    }
  }

  /// Marca o desmarca un lugar como favorito, actualizando el
  /// estado local de inmediato (optimista) y sincronizando
  /// con el backend en segundo plano.
  Future<void> toggleFavorite(int placeId) async {
    final deviceId = await ref.read(deviceIdProvider.future);
    final repository = ref.read(favoritesRepositoryProvider);

    if (state.isFavorite(placeId)) {
      // Optimista: lo quitamos de la lista local de inmediato.
      final previous = state.favorites;
      state = state.copyWith(
        favorites: previous.where((f) => f.place.id != placeId).toList(),
      );

      try {
        await repository.removeFavorite(deviceId: deviceId, placeId: placeId);
      } catch (e) {
        // Si falla en el servidor, revertimos el cambio local.
        state = state.copyWith(favorites: previous);
      }
    } else {
      try {
        final newFavorite = await repository.addFavorite(
          deviceId: deviceId,
          placeId: placeId,
        );

        state = state.copyWith(
          favorites: [...state.favorites, newFavorite],
        );
      } catch (e) {
        state = state.copyWith(
          errorMessage: 'No se pudo guardar como favorito.',
        );
      }
    }
  }
}

final favoritesNotifierProvider =
    NotifierProvider<FavoritesNotifier, FavoritesState>(
  FavoritesNotifier.new,
);