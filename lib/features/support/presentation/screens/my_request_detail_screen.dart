import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/utils/date_time_format.dart';
import '../../data/models/my_request.dart';
import '../providers/my_request_detail_provider.dart';
import '../widgets/request_status_chip.dart';

class MyRequestDetailScreen extends ConsumerWidget {
  final String code;

  const MyRequestDetailScreen({super.key, required this.code});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(myRequestDetailProvider(code));

    try {
      await ref.read(myRequestDetailProvider(code).future);
    } catch (_) {
      // El error se muestra en pantalla; aquí solo se termina el "refresh".
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(myRequestDetailProvider(code));

    return Scaffold(
      appBar: AppBar(
        title: Text(code),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            tooltip: 'Copiar código',
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: code));
              if (!context.mounted) return;
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Código copiado')));
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _refresh(ref),
        child: detail.when(
          skipLoadingOnReload: true,
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(32),
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.grey),
              const SizedBox(height: 12),
              Text(
                error is ApiException
                    ? error.message
                    : 'No se pudo cargar la solicitud.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Center(
                child: FilledButton(
                  onPressed: () =>
                      ref.invalidate(myRequestDetailProvider(code)),
                  child: const Text('Reintentar'),
                ),
              ),
            ],
          ),
          data: (data) => _DetailBody(detail: data),
        ),
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  final MyRequestDetail detail;

  const _DetailBody({required this.detail});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        detail.subject ?? detail.type ?? 'Solicitud',
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(width: 8),
                    RequestStatusChip(
                      status: detail.status,
                      label: detail.statusLabel,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (detail.area != null)
                  _InfoRow(icon: Icons.apartment, text: detail.area!),
                _InfoRow(
                  icon: Icons.schedule,
                  text: 'Registrada el ${formatDateTime(detail.createdAt)}',
                ),
                if (detail.message != null && detail.message!.isNotEmpty)
                  _InfoRow(
                    icon: Icons.chat_bubble_outline,
                    text: 'Tu mensaje: ${detail.message}',
                  ),
                if (detail.closedAt != null)
                  _InfoRow(
                    icon: Icons.lock_outline,
                    text: 'Cerrada el ${formatDateTime(detail.closedAt!)}',
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('Historial', style: theme.textTheme.titleSmall),
        const SizedBox(height: 12),
        for (final event in detail.events) _EventTile(event: event),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  final MyRequestEvent event;

  const _EventTile({required this.event});

  IconData get _icon => switch (event.actor) {
    'you' => Icons.person_outline,
    'assistant' => Icons.smart_toy_outlined,
    'staff' => Icons.support_agent,
    _ => Icons.info_outline,
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isStaff = event.actor == 'staff';
    final background = isStaff
        ? scheme.primaryContainer
        : scheme.surfaceContainerHighest;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: background,
            child: Icon(_icon, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.label,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (event.body != null && event.body!.isNotEmpty)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 6),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: background,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(event.body!),
                  ),
                const SizedBox(height: 4),
                Text(
                  formatDateTime(event.createdAt),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}