import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../support/presentation/widgets/dni_photo_picker.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../../../support/data/models/support_info.dart';
import '../../data/models/chat_message.dart';
import '../providers/ai_chat_notifier.dart';
import 'place_result_card.dart';

class ChatBubble extends ConsumerWidget {
  final ChatMessage message;

  /// true solo para el último mensaje del chat: ahí las opciones del
  /// soporte están activas; en los anteriores ya no se pueden tocar.
  final bool isLatest;

  const ChatBubble({super.key, required this.message, this.isLatest = false});

  bool get _isUser => message.sender == ChatMessageSender.user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final support = message.responseData?.support;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Column(
        crossAxisAlignment: _isUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Align(
            alignment: _isUser ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: _isUser
                    ? colorScheme.primary
                    : colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(_isUser ? 18 : 4),
                  bottomRight: Radius.circular(_isUser ? 4 : 18),
                ),
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  color: _isUser
                      ? colorScheme.onPrimary
                      : colorScheme.onSurface,
                ),
              ),
            ),
          ),

          if (_isUser && message.failed)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.error_outline, size: 16, color: colorScheme.error),
                  const SizedBox(width: 4),
                  Text(
                    'No se pudo enviar',
                    style: TextStyle(fontSize: 12, color: colorScheme.error),
                  ),
                  if (isLatest && message.clientMessageId != null)
                    TextButton(
                      onPressed: () => ref
                          .read(aiChatNotifierProvider.notifier)
                          .retryMessage(message.clientMessageId!),
                      child: const Text('Reintentar'),
                    ),
                ],
              ),
            ),
          if (!_isUser && message.responseData != null) ...[
            if (message.responseData!.place != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: PlaceResultCard(place: message.responseData!.place!),
              ),
            if (message.responseData!.faqs.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: _FaqList(
                  faqs: message.responseData!.faqs
                      .map((f) => f.question)
                      .toList(),
                ),
              ),
            if (support != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: _SupportActions(support: support, isLatest: isLatest),
              ),
          ],
        ],
      ),
    );
  }
}

class _FaqList extends StatelessWidget {
  final List<String> faqs;

  const _FaqList({required this.faqs});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: faqs
          .map(
            (q) => Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.help_outline, size: 16),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      q,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

/// Elementos del flujo de soporte: código de la solicitud, botón de
/// inicio de sesión y opciones de respuesta.
class _SupportActions extends ConsumerWidget {
  final SupportInfo support;
  final bool isLatest;

  const _SupportActions({required this.support, required this.isLatest});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatLoading = ref.watch(
      aiChatNotifierProvider.select((s) => s.isLoading),
    );
    final authLoading = ref.watch(
      authNotifierProvider.select((a) => a.isLoading),
    );

    final children = <Widget>[];

    // Código de la solicitud (se conserva visible en el historial del chat).
    if (support.incident != null) {
      children.add(_IncidentCodeChip(code: support.incident!.code));
    }

    // El trámite exige identidad: botón para iniciar sesión.
    if (isLatest && support.step == 'login_required') {
      children.add(
        FilledButton.icon(
          icon: const Icon(Icons.login),
          label: const Text('Iniciar sesión con Google'),
          onPressed: authLoading
              ? null
              : () async {
                  // Se toman antes del await para no usar ref después.
                  final auth = ref.read(authNotifierProvider.notifier);
                  final chat = ref.read(aiChatNotifierProvider.notifier);

                  final ok = await auth.signIn();
                  if (ok) {
                    // Con la sesión iniciada se repite lo que pidió.
                    await chat.resendLastUserMessage();
                  }
                },
        ),
      );
    }

    // El flujo espera la foto del DNI: botón para tomarla o elegirla.
    if (isLatest && support.step == 'awaiting_photo') {
      children.add(
        FilledButton.icon(
          icon: const Icon(Icons.photo_camera),
          label: const Text('Adjuntar foto de DNI'),
          onPressed: chatLoading
              ? null
              : () async {
                  final chat = ref.read(aiChatNotifierProvider.notifier);
                  final path = await pickDniPhoto(context);

                  if (path != null) {
                    await chat.sendDniPhoto(path);
                  }
                },
        ),
      );
    }

    // Opciones de respuesta como botones.
    if (isLatest && support.options.isNotEmpty) {
      children.add(
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: support.options
              .map(
                (option) => OutlinedButton(
                  onPressed: chatLoading
                      ? null
                      : () => ref
                            .read(aiChatNotifierProvider.notifier)
                            .sendMessage(option, fromOption: true),
                  child: Text(option),
                ),
              )
              .toList(),
        ),
      );
    }

    if (children.isEmpty) return const SizedBox.shrink();

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.85,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(height: 6),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _IncidentCodeChip extends StatelessWidget {
  final String code;

  const _IncidentCodeChip({required this.code});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () async {
        await Clipboard.setData(ClipboardData(text: code));
        if (!context.mounted) return;
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Código copiado')));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: colorScheme.outline),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.confirmation_number_outlined, size: 16),
            const SizedBox(width: 6),
            Text(code, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 8),
            const Icon(Icons.copy, size: 14),
          ],
        ),
      ),
    );
  }
}
