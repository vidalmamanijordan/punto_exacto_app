import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/punto/brand.dart';
import '../../../../core/widgets/punto/lists.dart';
import '../../../../core/widgets/punto/punto_icons.dart';
import '../../../../core/widgets/punto/requests.dart';
import '../providers/my_requests_notifier.dart';
import 'my_request_detail_screen.dart';

String _fmtDate(DateTime value) {
  const months = [
    'ene', 'feb', 'mar', 'abr', 'may', 'jun',
    'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
  ];
  final d = value.toLocal();
  final now = DateTime.now();
  final mon = months[d.month - 1];
  if (d.year == now.year) {
    final hh = d.hour.toString().padLeft(2, '0');
    final mm = d.minute.toString().padLeft(2, '0');
    return '${d.day} $mon, $hh:$mm';
  }
  return '${d.day} $mon ${d.year}';
}

class MyRequestsScreen extends ConsumerWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(myRequestsNotifierProvider);

    ref.listen(myRequestsNotifierProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage &&
          next.items.isNotEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
    });

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScreenHeader(title: 'Mis solicitudes'),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () =>
                  ref.read(myRequestsNotifierProvider.notifier).load(),
              child: _buildBody(context, ref, state),
            ),
          ),
        ],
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
          EmptyState(
            title: 'No se pudieron cargar tus solicitudes',
            message: state.errorMessage!,
            actionLabel: 'Reintentar',
            actionIcon: PuntoIcons.reuse,
            onAction: () =>
                ref.read(myRequestsNotifierProvider.notifier).load(),
          ),
        ],
      );
    }

    if (state.items.isEmpty) {
      return const _NoItemsState();
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      itemCount: state.items.length + (state.hasMore ? 1 : 0),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index == state.items.length) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: state.isLoadingMore
                  ? const CircularProgressIndicator()
                  : PlainIconButton(
                      icon: PuntoIcons.chevronDown,
                      tooltip: 'Cargar más',
                      onPressed: () =>
                          ref.read(myRequestsNotifierProvider.notifier).loadMore(),
                    ),
            ),
          );
        }

        final item = state.items[index];
        return RequestCard(
          status: item.status,
          statusLabel: item.statusLabel,
          date: _fmtDate(item.createdAt),
          subject: item.subject ?? item.type ?? 'Solicitud',
          code: item.code,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => MyRequestDetailScreen(code: item.code),
            ),
          ),
        );
      },
    );
  }
}

class _NoItemsState extends StatelessWidget {
  const _NoItemsState();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: const [
        EmptyState(
          title: 'Aún no tienes solicitudes',
          message:
              'Cuando registres una desde el chat, aparecerá aquí.',
          actionLabel: 'Ir al asistente',
          actionIcon: PuntoIcons.chat,
          onAction: null,
        ),
      ],
    );
  }
}
