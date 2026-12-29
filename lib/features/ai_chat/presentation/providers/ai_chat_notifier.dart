import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/device/device_id_provider.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/utils/uuid_v4.dart';
import '../../../support/presentation/providers/support_providers.dart';
import '../../data/models/chat_message.dart';
import '../../data/models/chat_response.dart';
import 'ai_chat_providers.dart';
import 'ai_chat_state.dart';
import '../../../search_history/presentation/providers/search_history_notifier.dart';

class AiChatNotifier extends Notifier<AiChatState> {
  @override
  AiChatState build() => const AiChatState();

  void setCampus(int? campusId) {
    state = state.copyWith(selectedCampusId: campusId);
  }

  Future<void> sendMessage(String text, {bool fromOption = false}) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || state.isLoading) return;

    // 1. Agregamos el mensaje del usuario de inmediato, para que
    //    la conversación se sienta instantánea mientras esperamos
    //    la respuesta del backend. Lleva un identificador propio que
    //    reutilizará si hay que reintentarlo.
    final userMessage = ChatMessage(
      sender: ChatMessageSender.user,
      text: trimmed,
      clientMessageId: generateUuidV4(),
      fromOption: fromOption,
    );

    state = state.copyWith(
      messages: [...state.messages, userMessage],
      isLoading: true,
      clearError: true,
    );

    await _deliver(userMessage);
  }

  /// Envía la foto del DNI de la solicitud en curso.
  Future<void> sendDniPhoto(String filePath) async {
    if (state.isLoading) return;

    final userMessage = ChatMessage(
      sender: ChatMessageSender.user,
      text: 'Foto del DNI adjunta',
      clientMessageId: generateUuidV4(),
      attachmentPath: filePath,
    );

    state = state.copyWith(
      messages: [...state.messages, userMessage],
      isLoading: true,
      clearError: true,
    );

    await _deliver(userMessage);
  }

  /// Reintenta un mensaje que no se pudo enviar, con el mismo
  /// identificador: si el servidor ya lo procesó, devuelve su respuesta
  /// guardada en vez de ejecutarlo otra vez.
  Future<void> retryMessage(String clientMessageId) async {
    if (state.isLoading) return;

    final index = state.messages.indexWhere(
      (m) => m.clientMessageId == clientMessageId && m.failed,
    );
    if (index == -1) return;

    final pending = state.messages[index].copyWith(failed: false);
    final updated = [...state.messages];
    updated[index] = pending;

    state = state.copyWith(
      messages: updated,
      isLoading: true,
      clearError: true,
    );

    await _deliver(pending);
  }

  /// Reenvía el último mensaje de texto escrito por la persona. Se usa
  /// después de iniciar sesión, para continuar el trámite que había pedido.
  Future<void> resendLastUserMessage() async {
    for (final message in state.messages.reversed) {
      if (message.sender == ChatMessageSender.user &&
          message.attachmentPath == null) {
        await sendMessage(message.text);
        return;
      }
    }
  }

  Future<void> _deliver(ChatMessage userMessage) async {
    try {
      final attachment = userMessage.attachmentPath;
      final ChatResponse response;

      if (attachment != null) {
        final sessionId = state.sessionId;

        if (sessionId == null) {
          throw const ApiException(
            message: 'La solicitud ya no está esperando la foto. Inicia de nuevo desde el chat.',
          );
        }

        response = await ref
            .read(supportRepositoryProvider)
            .uploadDniPhoto(
              sessionId: sessionId,
              filePath: attachment,
              clientMessageId: userMessage.clientMessageId,
            );
      } else {
        final repository = ref.read(aiChatRepositoryProvider);
        final deviceId = await ref.read(deviceIdProvider.future);

        response = await repository.sendMessage(
          message: userMessage.text,
          campusId: state.selectedCampusId,
          deviceId: deviceId,
          sessionId: state.sessionId,
          clientMessageId: userMessage.clientMessageId,
        );
      }

      final assistantMessage = ChatMessage(
        sender: ChatMessageSender.assistant,
        text: response.message,
        responseData: response.data,
      );

      // El backend manda session_id mientras hay un flujo de soporte
      // activo; si no lo manda, el flujo terminó y se olvida la sesión.
      state = state.copyWith(
        messages: [...state.messages, assistantMessage],
        isLoading: false,
        sessionId: response.sessionId,
        clearSession: response.sessionId == null,
      );

      // La foto ya está en el servidor: se borra la copia del teléfono.
      if (attachment != null) {
        await _deleteQuietly(attachment);
      }

      // Lo escrito dentro del flujo de soporte (códigos, confirmaciones)
      // no se guarda en el historial de búsquedas.
      if (attachment == null &&
          !userMessage.fromOption &&
          response.data.support == null) {
        ref
            .read(searchHistoryNotifierProvider.notifier)
            .logSearch(
              searchText: userMessage.text,
              placeId: response.data.place?.id,
            );
      }
    } on ApiException catch (e) {
      _markFailed(userMessage, e.message);
    } catch (_) {
      // Cualquier otro error (p. ej. una respuesta con formato inesperado)
      // no debe dejar el chat cargando para siempre.
      _markFailed(userMessage, 'No se pudo procesar la respuesta.');
    }
  }

  void _markFailed(ChatMessage userMessage, String errorMessage) {
    final updated = [
      for (final m in state.messages)
        m.clientMessageId == userMessage.clientMessageId
            ? m.copyWith(failed: true)
            : m,
    ];

    state = state.copyWith(
      messages: updated,
      isLoading: false,
      errorMessage: errorMessage,
    );
  }

  Future<void> _deleteQuietly(String path) async {
    try {
      await File(path).delete();
    } catch (_) {
      // Si no se puede borrar, Android limpia la caché de la app más adelante.
    }
  }
}

final aiChatNotifierProvider = NotifierProvider<AiChatNotifier, AiChatState>(
  AiChatNotifier.new,
);
