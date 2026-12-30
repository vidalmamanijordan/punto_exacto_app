import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/punto/lists.dart';
import '../../../core/widgets/punto/main_nav.dart';
import '../../../core/widgets/punto/punto_icons.dart';
import '../../auth/presentation/providers/auth_notifier.dart';
import '../../favorites/presentation/providers/favorites_notifier.dart';
import '../../search_history/presentation/providers/search_history_notifier.dart';
import '../../ai_chat/presentation/providers/ai_chat_notifier.dart';
import '../../ai_chat/presentation/screens/chat_screen.dart';
import '../../favorites/presentation/screens/favorites_screen.dart';
import '../../search_history/presentation/screens/search_history_screen.dart';
import '../../support/presentation/screens/my_requests_screen.dart';

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _index = 0;
  final _built = <int>{0};

  void _go(int i) {
    if (_built.contains(i)) {
      if (i == 1) ref.read(favoritesNotifierProvider.notifier).loadFavorites();
      if (i == 2) ref.read(searchHistoryNotifierProvider.notifier).loadHistory();
    }
    setState(() {
      _built.add(i);
      _index = i;
    });
  }

  void _onHistorySelected(String text) {
    ref.read(aiChatNotifierProvider.notifier).sendMessage(text);
    setState(() => _index = 0);
  }

  @override
  Widget build(BuildContext context) {
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;

    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _index = 0);
      },
      child: Scaffold(
        body: IndexedStack(
          index: _index,
          children: [
            ChatScreen(onGoToRequests: () => _go(3)),
            _built.contains(1)
                ? const FavoritesScreen()
                : const SizedBox.shrink(),
            _built.contains(2)
                ? SearchHistoryScreen(onSelected: _onHistorySelected)
                : const SizedBox.shrink(),
            _built.contains(3)
                ? const _RequestsTab()
                : const SizedBox.shrink(),
          ],
        ),
        bottomNavigationBar: keyboardOpen
            ? null
            : MainBottomNav(index: _index, onSelected: _go),
      ),
    );
  }
}

class _RequestsTab extends ConsumerWidget {
  const _RequestsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authNotifierProvider);

    if (!auth.isSignedIn) {
      return Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: MediaQuery.paddingOf(context).top),
            Expanded(
              child: EmptyState(
                title: 'Inicia sesión para ver tus solicitudes',
                message:
                    'Aquí verás el avance y las respuestas de cada solicitud.',
                actionLabel: 'Iniciar sesión con Google',
                actionIcon: PuntoIcons.user,
                onAction: auth.isLoading
                    ? null
                    : () {
                        ref.read(authNotifierProvider.notifier).signIn();
                      },
              ),
            ),
          ],
        ),
      );
    }

    return const MyRequestsScreen();
  }
}
