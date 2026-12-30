import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/punto/brand.dart';
import '../../../../core/widgets/punto/chat.dart';
import '../../../../core/widgets/punto/punto_icons.dart';
import '../../../../core/widgets/punto/punto_text.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../../../directions/presentation/screens/navigation_screen.dart';
import '../../../favorites/presentation/providers/favorites_notifier.dart';
import '../../../support/presentation/widgets/dni_photo_picker.dart';
import '../../data/models/chat_message.dart';
import '../providers/ai_chat_notifier.dart';
import '../providers/campus_providers.dart';

class ChatBubble extends ConsumerWidget {
  const ChatBubble({
    super.key,
    required this.message,
    this.isLatest = false,
  });

  final ChatMessage message;

  /// true solo para el último mensaje: las acciones de soporte están activas.
  final bool isLatest;

  bool get _isUser => message.sender == ChatMessageSender.user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final place = message.responseData?.place;
    final support = message.responseData?.support;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Column(
        crossAxisAlignment:
            _isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          // ── Burbuja principal ───────────────────────────────────────────
          MessageBubble(isUser: _isUser, text: message.text),

          // ── Error al enviar ─────────────────────────────────────────────
          if (_isUser && message.failed)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: _FailedRow(message: message, isLatest: isLatest),
            ),

          // ── Tarjeta de lugar ────────────────────────────────────────────
          if (!_isUser && place != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: _PlaceCardWidget(place: place),
            ),

          // ── Acciones de soporte (solo en el último mensaje) ─────────────
          if (!_isUser && support != null) ...[
            // Código de solicitud: siempre visible en el historial
            if (support.incident != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: _IncidentCodeButton(code: support.incident!.code),
              ),

            if (isLatest) ...[
              if (support.step == 'login_required')
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: _LoginButton(),
                ),

              if (support.step == 'awaiting_photo')
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: _DniCard(),
                ),

              if (support.options.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: _OptionsWidget(options: support.options),
                ),
            ],
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Fila de error (mensaje fallido)
// ---------------------------------------------------------------------------

class _FailedRow extends ConsumerWidget {
  const _FailedRow({required this.message, required this.isLatest});

  final ChatMessage message;
  final bool isLatest;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.error_outline, size: 15, color: AppColors.danger),
        const SizedBox(width: 4),
        Text(
          'No se pudo enviar',
          style: puntoText(13, 17, color: AppColors.danger),
        ),
        if (isLatest && message.clientMessageId != null) ...[
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => ref
                .read(aiChatNotifierProvider.notifier)
                .retryMessage(message.clientMessageId!),
            child: Text(
              'Reintentar',
              style: puntoText(
                13,
                17,
                color: AppColors.navy,
                weight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Tarjeta de lugar con favorito e iniciar recorrido
// ---------------------------------------------------------------------------

class _PlaceCardWidget extends ConsumerWidget {
  const _PlaceCardWidget({required this.place});

  final dynamic place; // PlaceModel

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(
      favoritesNotifierProvider.select((s) => s.isFavorite(place.id as int)),
    );

    // Campus: tomamos el nombre del campus actualmente seleccionado
    final campusesAsync = ref.watch(campusListProvider);
    final selectedId = ref.watch(
      aiChatNotifierProvider.select((s) => s.selectedCampusId),
    );
    final campusName = campusesAsync.maybeWhen(
      data: (list) {
        if (selectedId == null || list.isEmpty) return 'UPeU';
        return list
            .firstWhere(
              (c) => c.id == selectedId,
              orElse: () => list.first,
            )
            .name;
      },
      orElse: () => 'UPeU',
    );

    final favoriteBtn = IconButton(
      tooltip: isFavorite ? 'Quitar de favoritos' : 'Guardar en favoritos',
      onPressed: () => ref
          .read(favoritesNotifierProvider.notifier)
          .toggleFavorite(place.id as int),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 40, height: 40),
      icon: Icon(
        isFavorite ? PuntoIcons.heartFill : PuntoIcons.heart,
        size: 22,
        color: isFavorite ? const Color(0xFFEF4444) : AppColors.muted,
      ),
    );

    return PlaceCard(
      name: place.name as String,
      campus: campusName,
      block: place.building as String?,
      floor: place.floor as String?,
      room: place.room as String?,
      favorite: favoriteBtn,
      onStart: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => NavigationScreen(
            placeId: place.id as int,
            placeName: place.name as String,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Código de solicitud (chip copiable)
// ---------------------------------------------------------------------------

class _IncidentCodeButton extends StatelessWidget {
  const _IncidentCodeButton({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return PuntoButton(
      label: code,
      icon: PuntoIcons.copy,
      secondary: true,
      expand: false,
      onPressed: () async {
        await Clipboard.setData(ClipboardData(text: code));
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Código copiado')),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Botón de inicio de sesión
// ---------------------------------------------------------------------------

class _LoginButton extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authLoading = ref.watch(
      authNotifierProvider.select((a) => a.isLoading),
    );

    return PuntoButton(
      label: 'Iniciar sesión con Google',
      icon: PuntoIcons.user,
      onPressed: authLoading
          ? null
          : () async {
              final auth = ref.read(authNotifierProvider.notifier);
              final chat = ref.read(aiChatNotifierProvider.notifier);
              final ok = await auth.signIn();
              if (ok) await chat.resendLastUserMessage();
            },
    );
  }
}

// ---------------------------------------------------------------------------
// Tarjeta de solicitud de foto DNI
// ---------------------------------------------------------------------------

class _DniCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatLoading = ref.watch(
      aiChatNotifierProvider.select((s) => s.isLoading),
    );

    return DniRequestCard(
      onAttach: chatLoading
          ? null
          : () async {
              final chat = ref.read(aiChatNotifierProvider.notifier);
              final path = await pickDniPhoto(context);
              if (path != null) await chat.sendDniPhoto(path);
            },
      onCancel: chatLoading
          ? null
          : () => ref
              .read(aiChatNotifierProvider.notifier)
              .sendMessage('cancelar'),
    );
  }
}

// ---------------------------------------------------------------------------
// Opciones de respuesta
// ---------------------------------------------------------------------------

class _OptionsWidget extends ConsumerWidget {
  const _OptionsWidget({required this.options});

  final List<String> options;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatLoading = ref.watch(
      aiChatNotifierProvider.select((s) => s.isLoading),
    );

    return ChatOptions(
      options: options,
      onSelected: chatLoading
          ? null
          : (option) => ref
              .read(aiChatNotifierProvider.notifier)
              .sendMessage(option, fromOption: true),
    );
  }
}
