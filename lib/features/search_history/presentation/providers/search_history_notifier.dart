import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/device/device_id_provider.dart';
import '../../data/models/search_history_model.dart';
import 'search_history_providers.dart';

class SearchHistoryState {
  final List<SearchHistoryModel> items;
  final bool isLoading;
  final String? errorMessage;

  const SearchHistoryState({
    this.items = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  SearchHistoryState copyWith({
    List<SearchHistoryModel>? items,
    bool? isLoading,
    String? errorMessage,
  }) {
    return SearchHistoryState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class SearchHistoryNotifier extends Notifier<SearchHistoryState> {
  @override
  SearchHistoryState build() {
    return const SearchHistoryState();
  }

  Future<void> loadHistory() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final deviceId = await ref.read(deviceIdProvider.future);
      final items = await ref
          .read(searchHistoryRepositoryProvider)
          .getHistory(deviceId);

      state = state.copyWith(items: items, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'No se pudo cargar el historial.',
      );
    }
  }

  /// Registra una búsqueda de forma silenciosa. Se llama
  /// automáticamente después de cada mensaje del chat.
  Future<void> logSearch({required String searchText, int? placeId}) async {
    final deviceId = await ref.read(deviceIdProvider.future);

    await ref
        .read(searchHistoryRepositoryProvider)
        .logSearch(
          deviceId: deviceId,
          searchText: searchText,
          placeId: placeId,
        );
  }

  Future<void> clearHistory() async {
    final previous = state.items;

    // Optimista: limpiamos la vista de inmediato.
    state = state.copyWith(items: []);

    try {
      final deviceId = await ref.read(deviceIdProvider.future);
      await ref.read(searchHistoryRepositoryProvider).clearHistory(deviceId);
    } catch (e) {
      // Si falla, restauramos la lista anterior.
      state = state.copyWith(
        items: previous,
        errorMessage: 'No se pudo limpiar el historial.',
      );
    }
  }
}

final searchHistoryNotifierProvider =
    NotifierProvider<SearchHistoryNotifier, SearchHistoryState>(
      SearchHistoryNotifier.new,
    );
