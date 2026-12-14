import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/search_history_notifier.dart';

class SearchHistoryScreen extends ConsumerStatefulWidget {
  const SearchHistoryScreen({super.key});

  @override
  ConsumerState<SearchHistoryScreen> createState() =>
      _SearchHistoryScreenState();
}

class _SearchHistoryScreenState extends ConsumerState<SearchHistoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(searchHistoryNotifierProvider.notifier).loadHistory(),
    );
  }

  Future<void> _confirmClear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limpiar historial'),
        content: const Text(
          '¿Seguro que deseas borrar todo tu historial de búsqueda? '
          'Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Borrar todo'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      ref.read(searchHistoryNotifierProvider.notifier).clearHistory();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchHistoryNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Búsqueda'),
        actions: [
          if (state.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Limpiar historial',
              onPressed: _confirmClear,
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () =>
            ref.read(searchHistoryNotifierProvider.notifier).loadHistory(),
        child: _buildBody(state),
      ),
    );
  }

  Widget _buildBody(SearchHistoryState state) {
    if (state.isLoading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.items.isEmpty) {
      return ListView(
        children: const [
          Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              children: [
                Icon(Icons.history, size: 48, color: Colors.grey),
                SizedBox(height: 12),
                Text(
                  'Todavía no tienes búsquedas registradas.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      );
    }

    return ListView.separated(
      itemCount: state.items.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = state.items[index];

        return ListTile(
          leading: Icon(
            item.place != null ? Icons.place_outlined : Icons.search,
            color: Colors.grey,
          ),
          title: Text(item.searchText),
          subtitle: item.place != null ? Text(item.place!.name) : null,
          trailing: const Icon(Icons.north_west, size: 18, color: Colors.grey),
          onTap: () {
            // Al tocar, devolvemos el texto para que el chat lo
            // vuelva a enviar (ver conexión en el paso siguiente).
            Navigator.of(context).pop(item.searchText);
          },
        );
      },
    );
  }
}
