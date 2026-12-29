import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/date_time_format.dart';
import '../providers/my_requests_notifier.dart';
import '../widgets/request_status_chip.dart';
import 'my_request_detail_screen.dart';

class MyRequestsScreen extends ConsumerWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(myRequestsNotifierProvider);

    // Si falla una recarga con la lista ya visible, avisa sin taparla.
    ref.listen(myRequestsNotifierProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage &&
          next.items.isNotEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Mis solicitudes')),
      body: RefreshIndicator(
        onRefresh: () => ref.read(myRequestsNotifierProvider.notifier).load(),
        child: _buildBody(context, ref, state),
      ),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref, MyRequestsState state) {
    if (state.isLoading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null && state.items.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(32),
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.grey),
          const SizedBox(height: 12),
          Text(state.errorMessage!, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          Center(
            child: FilledButton(
              onPressed: () =>
                  ref.read(myRequestsNotifierProvider.notifier).load(),
              child: const Text('Reintentar'),
            ),
          ),
        ],
      );
    }

    if (state.items.isEmpty) {
      return ListView(
        // ListView para que el "pull to refresh" funcione también vacía.
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              children: [
                Icon(Icons.assignment_outlined, size: 48, color: Colors.grey),
                SizedBox(height: 12),
                Text(
                  'Todavía no tienes solicitudes.\n'
                  'Cuando registres una desde el chat, aparecerá aquí.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      );
    }

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      itemCount: state.items.length + (state.hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == state.items.length) {
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: state.isLoadingMore
                  ? const CircularProgressIndicator()
                  : TextButton(
                      onPressed: () => ref
                          .read(myRequestsNotifierProvider.notifier)
                          .loadMore(),
                      child: const Text('Cargar más'),
                    ),
            ),
          );
        }

        final item = state.items[index];

        return Card(
          child: ListTile(
            isThreeLine: true,
            title: Text(item.subject ?? item.type ?? 'Solicitud'),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.code),
                  Text(formatDateTime(item.createdAt)),
                ],
              ),
            ),
            trailing: RequestStatusChip(
              status: item.status,
              label: item.statusLabel,
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => MyRequestDetailScreen(code: item.code),
                ),
              );
            },
          ),
        );
      },
    );
  }
}