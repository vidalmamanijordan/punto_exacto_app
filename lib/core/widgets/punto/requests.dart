import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'punto_text.dart';

/// Etiqueta de estado. [status] es el código del backend y [label] el
/// `status_label` que ya llega escrito.
class StatusTag extends StatelessWidget {
  const StatusTag({super.key, required this.status, required this.label});

  final String status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (status) {
      'open' => (AppColors.blueSoft, const Color(0xFF174AA8)),
      'in_progress' => (AppColors.goldSoft, const Color(0xFF7A4F00)),
      'awaiting_user' => (const Color(0xFFFBE3D6), const Color(0xFF8A3A12)),
      'resolved' => (const Color(0xFFDDF3E6), const Color(0xFF14683A)),
      _ => (const Color(0xFFE6EAF1), const Color(0xFF46536B)),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: puntoText(13, 18, weight: FontWeight.w600, color: foreground),
      ),
    );
  }
}

/// Tarjeta de la lista "Mis solicitudes".
class RequestCard extends StatelessWidget {
  const RequestCard({
    super.key,
    required this.status,
    required this.statusLabel,
    required this.date,
    required this.subject,
    required this.code,
    required this.onTap,
    this.selected = false,
  });

  final String status;
  final String statusLabel;
  final String date;
  final String subject;
  final String code;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.noteBg : AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: selected ? AppColors.navy : AppColors.line,
          width: selected ? 2 : 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  StatusTag(status: status, label: statusLabel),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      date,
                      textAlign: TextAlign.end,
                      style: puntoText(14, 17, color: AppColors.muted),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                subject.replaceAll('B-Learning', 'B\u2011Learning'),
                style: puntoText(17, 23, weight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(code, style: puntoText(14, 17, color: AppColors.muted)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tarjeta superior del detalle: estado, asunto y filas de datos.
class RequestSummary extends StatelessWidget {
  const RequestSummary({
    super.key,
    required this.status,
    required this.statusLabel,
    required this.subject,
    required this.rows,
  });

  final String status;
  final String statusLabel;
  final String subject;
  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StatusTag(status: status, label: statusLabel),
          const SizedBox(height: 12),
          Text(
            subject.replaceAll('B-Learning', 'B\u2011Learning'),
            style: puntoText(
              22,
              28,
              weight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 16),
          for (final (label, value) in rows)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Color(0xFFE8EDF5))),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: puntoText(15, 21, color: AppColors.muted)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      value,
                      textAlign: TextAlign.end,
                      style: puntoText(15, 21, weight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Un evento de "Seguimiento". La línea une este evento con el siguiente.
class TimelineEvent extends StatelessWidget {
  const TimelineEvent({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
    required this.isLast,
    this.body,
  });

  final IconData icon;
  final String title;
  final String date;
  final String? body;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final hasBody = body != null && body!.trim().isNotEmpty;

    return Stack(
      children: [
        if (!isLast)
          const Positioned(
            left: 19,
            top: 44,
            bottom: 4,
            child: SizedBox(
              width: 2,
              child: ColoredBox(color: AppColors.lineStrong),
            ),
          ),
        Padding(
          padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.blueSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 20, color: AppColors.navy),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: puntoText(16, 22, weight: FontWeight.w600)),
                    Text(date, style: puntoText(14, 20, color: AppColors.muted)),
                    if (hasBody) ...[
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.noteBg,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(6),
                            topRight: Radius.circular(16),
                            bottomLeft: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                          ),
                        ),
                        child: Text(body!, style: puntoText(16, 23)),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
