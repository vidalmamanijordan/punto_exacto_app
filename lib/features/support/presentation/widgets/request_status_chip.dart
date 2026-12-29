import 'package:flutter/material.dart';

class RequestStatusChip extends StatelessWidget {
  final String status;
  final String label;

  const RequestStatusChip({
    super.key,
    required this.status,
    required this.label,
  });

  MaterialColor get _color => switch (status) {
    'open' => Colors.blue,
    'awaiting_user' => Colors.orange,
    'in_progress' => Colors.indigo,
    'resolved' => Colors.green,
    'closed' => Colors.grey,
    'unconfirmed' => Colors.brown,
    _ => Colors.grey,
  };

  @override
  Widget build(BuildContext context) {
    final color = _color;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color.shade800,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
