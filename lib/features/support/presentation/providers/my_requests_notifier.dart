import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../../data/models/my_request.dart';
import 'support_providers.dart';

class MyRequestsState {
  final List<MyRequest> items;
  final bool isLoading;
  final bool isLoadingMore;
  final int currentPage;
  final int lastPage;
  final String? errorMessage;

  const MyRequestsState({
    this.items = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.currentPage = 1,
    this.lastPage = 1,
    this.errorMessage,
  });

  bool get hasMore => currentPage < lastPage;

  MyRequestsState copyWith({
    List<MyRequest>? items,
    bool? isLoading,
    bool? isLoadingMore,
    int? currentPage,
    int? lastPage,
    String? errorMessage,
    bool clearError = false,
  }) {
    return MyRequestsState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class MyRequestsNotifier extends Notifier<MyRequestsState> {
  @override
  MyRequestsState build() {
    // Carga la lista al abrir la pantalla (el provider se destruye al salir,
    // así que cada vez que se abre muestra datos frescos).
    Future.microtask(load);
    return const MyRequestsState(isLoading: true);
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final page = await ref.read(supportRepositoryProvider).getMyRequests();
      if (!ref.mounted) return;

      state = MyRequestsState(
        items: page.items,
        currentPage: page.currentPage,
        lastPage: page.lastPage,
      );
    } catch (e) {
      await _fail(e, 'No se pudieron cargar tus solicitudes.');
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;

    state = state.copyWith(isLoadingMore: true, clearError: true);

    try {
      final page = await ref
          .read(supportRepositoryProvider)
          .getMyRequests(page: state.currentPage + 1);
      if (!ref.mounted) return;

      state = state.copyWith(
        items: [...state.items, ...page.items],
        currentPage: page.currentPage,
        lastPage: page.lastPage,
        isLoadingMore: false,
      );
    } catch (e) {
      await _fail(e, 'No se pudieron cargar más solicitudes.');
    }
  }

  Future<void> _fail(Object error, String fallback) async {
    if (error is ApiException && error.statusCode == 401) {
      // El token ya no sirve (el cliente HTTP lo borró): se sincroniza la
      // sesión para que la app deje de mostrar una cuenta que ya no existe.
      await ref.read(authNotifierProvider.notifier).restore();
      if (!ref.mounted) return;

      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: 'Tu sesión venció. Inicia sesión de nuevo.',
      );
      return;
    }

    if (!ref.mounted) return;

    state = state.copyWith(
      isLoading: false,
      isLoadingMore: false,
      errorMessage: error is ApiException ? error.message : fallback,
    );
  }
}

final myRequestsNotifierProvider =
    NotifierProvider.autoDispose<MyRequestsNotifier, MyRequestsState>(
      MyRequestsNotifier.new,
    );
