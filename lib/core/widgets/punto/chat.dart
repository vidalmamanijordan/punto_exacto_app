import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'brand.dart';
import 'punto_icons.dart';
import 'punto_text.dart';

const _softShadow = [
  BoxShadow(color: Color(0x120B2A5B), blurRadius: 24, offset: Offset(0, 8)),
];

/// Burbuja de texto. La del usuario va a la derecha en azul marino; la del
/// asistente, a la izquierda en blanco con borde.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.text,
    required this.isUser,
    this.child,
  });

  final String text;
  final bool isUser;

  /// Reemplaza el texto simple (por ejemplo, una guía con pasos o una foto).
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final limit = constraints.maxWidth >= 600
            ? 520.0
            : constraints.maxWidth * (isUser ? 0.81 : 0.866);

        return Align(
          alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: limit),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUser ? AppColors.navy : AppColors.surface,
                border: isUser ? null : Border.all(color: AppColors.line),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isUser ? 20 : 6),
                  bottomRight: Radius.circular(isUser ? 6 : 20),
                ),
              ),
              child: child ??
                  Text(
                    text,
                    style: puntoText(
                      16,
                      23,
                      color: isUser ? Colors.white : AppColors.ink,
                    ),
                  ),
            ),
          ),
        );
      },
    );
  }
}

/// Ícono de lugar sobre dorado suave, 44x44.
class PlaceBadge extends StatelessWidget {
  const PlaceBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.goldSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Icon(PuntoIcons.pin, size: 24, color: AppColors.onGoldSoft),
    );
  }
}

/// Tarjeta de lugar dentro de la conversación.
class PlaceCard extends StatelessWidget {
  const PlaceCard({
    super.key,
    required this.name,
    required this.campus,
    required this.favorite,
    required this.onStart,
    this.block,
    this.floor,
    this.room,
  });

  final String name;
  final String campus;
  final String? block;
  final String? floor;
  final String? room;

  /// Botón de favorito que ya existe, con los íconos heart y heartFill.
  final Widget favorite;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final facts = [
      (label: 'Bloque', value: block),
      (label: 'Piso', value: floor),
      (label: 'Sala', value: room),
    ].where((fact) => fact.value != null && fact.value!.trim().isNotEmpty);

    return Container(
      constraints: const BoxConstraints(maxWidth: 480),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(24),
        boxShadow: _softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const PlaceBadge(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: puntoText(18, 23, weight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(
                      'Campus $campus',
                      style: puntoText(14, 17, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              favorite,
            ],
          ),
          if (facts.isNotEmpty) ...[
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (index, fact) in facts.indexed) ...[
                  if (index > 0) const SizedBox(width: 8),
                  Expanded(child: _fact(fact.label, fact.value!)),
                ],
              ],
            ),
          ],
          const SizedBox(height: 14),
          PuntoButton(
            label: 'Iniciar recorrido',
            icon: PuntoIcons.walk,
            onPressed: onStart,
          ),
        ],
      ),
    );
  }

  Widget _fact(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: puntoText(13, 16, color: AppColors.muted)),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: puntoText(16, 19, weight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

/// Opciones que manda el backend. Dos opciones cortas comparten fila; las
/// demás van una debajo de otra.
class ChatOptions extends StatelessWidget {
  const ChatOptions({super.key, required this.options, required this.onSelected});

  final List<String> options;
  final ValueChanged<String>? onSelected;

  @override
  Widget build(BuildContext context) {
    final inRow =
        options.length == 2 && options.every((option) => option.length <= 16);
    final buttons = [
      for (final option in options)
        PuntoButton(
          label: option,
          secondary: true,
          onPressed: onSelected == null ? null : () => onSelected!(option),
        ),
    ];

    if (inRow) {
      return Row(
        children: [
          Expanded(child: buttons[0]),
          const SizedBox(width: 10),
          Expanded(child: buttons[1]),
        ],
      );
    }

    return Column(
      children: [
        for (final (index, button) in buttons.indexed) ...[
          if (index > 0) const SizedBox(height: 10),
          button,
        ],
      ],
    );
  }
}

/// Paso en el que se pide la foto del DNI.
class DniRequestCard extends StatelessWidget {
  const DniRequestCard({super.key, required this.onAttach, required this.onCancel});

  final VoidCallback? onAttach;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 480),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(24),
        boxShadow: _softShadow,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(PuntoIcons.shield, size: 22, color: AppColors.navy),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Solo la verá el personal que atiende tu solicitud.',
                  style: puntoText(15, 21, color: const Color(0xFF46536B)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          PuntoButton(
            label: 'Adjuntar foto de DNI',
            icon: PuntoIcons.camera,
            onPressed: onAttach,
          ),
          const SizedBox(height: 12),
          PuntoButton(label: 'Cancelar', secondary: true, onPressed: onCancel),
        ],
      ),
    );
  }
}

/// Campo de 56 de alto con el botón de enviar dentro.
class ChatInput extends StatelessWidget {
  const ChatInput({
    super.key,
    required this.controller,
    required this.onSend,
    this.focusNode,
    this.enabled = true,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final VoidCallback onSend;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Container(
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.only(left: 20, right: 5),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.lineStrong),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.send,
                keyboardType: TextInputType.text,
                onSubmitted: enabled ? (_) => onSend() : null,
                style: puntoText(16, 22),
                cursorColor: AppColors.navy,
                decoration: InputDecoration(
                  isCollapsed: true,
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  hintText: 'Escribe un lugar o una consulta',
                  hintMaxLines: 1,
                  hintStyle: puntoText(16, 22, color: AppColors.muted),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip: 'Enviar',
              onPressed: enabled ? onSend : null,
              constraints: const BoxConstraints.tightFor(width: 44, height: 44),
              padding: EdgeInsets.zero,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.navy,
                foregroundColor: Colors.white,
                disabledBackgroundColor: AppColors.lineStrong,
                disabledForegroundColor: Colors.white,
                shape: const CircleBorder(),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: const Icon(PuntoIcons.send, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
