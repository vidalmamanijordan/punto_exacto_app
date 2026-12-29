import '../../data/models/chat_message.dart';

class AiChatState {
  final List<ChatMessage> messages;
  final bool isLoading;
  final String? errorMessage;
  final int? selectedCampusId;

  /// Sesión del flujo de soporte en curso (la entrega el backend).
  final String? sessionId;

  const AiChatState({
    this.messages = const [],
    this.isLoading = false,
    this.errorMessage,
    this.selectedCampusId,
    this.sessionId,
  });

  AiChatState copyWith({
    List<ChatMessage>? messages,
    bool? isLoading,
    String? errorMessage,
    int? selectedCampusId,
    String? sessionId,
    bool clearError = false,
    bool clearSession = false,
  }) {
    return AiChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      selectedCampusId: selectedCampusId ?? this.selectedCampusId,
      sessionId: clearSession ? null : (sessionId ?? this.sessionId),
    );
  }
}
