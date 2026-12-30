import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/punto/brand.dart';
import '../../../../core/widgets/punto/punto_icons.dart';
import '../../../../core/widgets/punto/punto_text.dart';
import '../../../../core/widgets/punto/requests.dart';
import '../../data/models/my_request.dart';
import '../providers/my_request_detail_provider.dart';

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

class MyRequestDetailScreen extends ConsumerWidget {
  const MyRequestDetailScreen({super.key, required this.code});

  final String code;

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(myRequestDetailProvider(code));
    try {
      await ref.read(myRequestDetailProvider(code).future);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(myRequestDetailProvider(code));

    final copyAction = PlainIconButton(
      icon: PuntoIcons.copy,
      tooltip: 'Copiar código',
      onPressed: () async {
        await Clipboard.setData(ClipboardData(text: code));
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Código copiado')),
        );
      },
    );

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScreenHeader(
            title: code,
            onBack: () => Navigator.of(context).pop(),
            action: copyAction,
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => _refresh(ref),
              child: detail.when(
                skipLoadingOnReload: true,
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (error, _) => ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(32),
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: AppColors.muted,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      error is ApiException
                          ? error.message
                          : 'No se pudo cargar la solicitud.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: TextButton(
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
          ),
        ],
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.detail});

  final MyRequestDetail detail;

  @override
  Widget build(BuildContext context) {
    final rows = <(String, String)>[
      if (detail.area != null) ('Área', detail.area!),
      ('Código', detail.code),
      ('Registrada', _fmtDate(detail.createdAt)),
      if (detail.closedAt != null) ('Cerrada', _fmtDate(detail.closedAt!)),
    ];

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      children: [
        RequestSummary(
          status: detail.status,
          statusLabel: detail.statusLabel,
          subject: detail.subject ?? detail.type ?? 'Solicitud',
          rows: rows,
        ),
        if (detail.events.isNotEmpty) ...[
          const SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 16),
            child: Text(
              'Seguimiento',
              style: puntoText(
                18,
                24,
                weight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
          ),
          for (var i = 0; i < detail.events.length; i++)
            TimelineEvent(
              icon: _iconFor(detail.events[i].actor),
              title: detail.events[i].label,
              date: _fmtDate(detail.events[i].createdAt),
              body: detail.events[i].body,
              isLast: i == detail.events.length - 1,
            ),
        ],
      ],
    );
  }

  IconData _iconFor(String actor) => switch (actor) {
        'you' => PuntoIcons.user,
        'assistant' => PuntoIcons.chat,
        'staff' => PuntoIcons.support,
        _ => PuntoIcons.check,
      };
}
