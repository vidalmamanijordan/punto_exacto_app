import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/punto/brand.dart';
import '../../../../core/widgets/punto/lists.dart';
import '../../../../core/widgets/punto/punto_icons.dart';
import '../../data/models/search_history_model.dart';
import '../providers/search_history_notifier.dart';

/// Agrupa los items por "Hoy", "Ayer" o "Anteriores".
List<({String? title, List<SearchHistoryModel> items})> _groupItems(
  List<SearchHistoryModel> items,
) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(const Duration(days: 1));

  final todayItems = <SearchHistoryModel>[];
  final yesterdayItems = <SearchHistoryModel>[];
  final olderItems = <SearchHistoryModel>[];

  for (final item in items) {
    final raw = item.createdAt;
    if (raw == null) {
      olderItems.add(item);
      continue;
    }
    final dt = DateTime.tryParse(raw);
    if (dt == null) {
      olderItems.add(item);
      continue;
    }
    final local = dt.toLocal();
    final day = DateTime(local.year, local.month, local.day);
    if (day == today) {
      todayItems.add(item);
    } else if (day == yesterday) {
      yesterdayItems.add(item);
    } else {
      olderItems.add(item);
    }
  }

  return [
    if (todayItems.isNotEmpty) (title: 'Hoy', items: todayItems),
    if (yesterdayItems.isNotEmpty) (title: 'Ayer', items: yesterdayItems),
    if (olderItems.isNotEmpty) (title: 'Anteriores', items: olderItems),
  ];
}

class SearchHistoryScreen extends ConsumerStatefulWidget {
  const SearchHistoryScreen({super.key, this.onSelected});

  /// Si se proporciona, se llama al tocar un elemento en lugar de
  /// hacer `Navigator.pop(texto)`.
  final ValueChanged<String>? onSelected;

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
    final hasItems = state.items.isNotEmpty;

    final trashBtn = hasItems
        ? PlainIconButton(
            icon: PuntoIcons.trash,
            tooltip: 'Limpiar historial',
            onPressed: _confirmClear,
          )
        : null;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScreenHeader(title: 'Historial', action: trashBtn),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () =>
                  ref.read(searchHistoryNotifierProvider.notifier).loadHistory(),
              child: _buildBody(state),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(SearchHistoryState state) {
    if (state.isLoading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.items.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(32),
        children: const [
          EmptyState(
            title: 'Sin búsquedas registradas',
            message: 'Tus consultas al asistente aparecerán aquí.',
            actionLabel: 'Ir al asistente',
            actionIcon: PuntoIcons.chat,
            onAction: null,
          ),
        ],
      );
    }

    final groups = _groupItems(state.items);

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      itemCount: groups.length,
      separatorBuilder: (context, index) => const SizedBox(height: 20),
      itemBuilder: (context, groupIndex) {
        final group = groups[groupIndex];
        final rows = group.items
            .map(
              (item) => HistoryRow(
                query: item.searchText,
                placeName: item.place?.name,
                onTap: () {
                  final onSelected = widget.onSelected;
                  if (onSelected != null) {
                    onSelected(item.searchText);
                  } else {
                    Navigator.of(context).pop(item.searchText);
                  }
                },
              ),
            )
            .toList();

        return HistoryGroup(title: group.title, rows: rows);
      },
    );
  }
}
