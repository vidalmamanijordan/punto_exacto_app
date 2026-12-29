import 'chat_response.dart';

enum ChatMessageSender { user, assistant }

class ChatMessage {
  final ChatMessageSender sender;
  final String text;
  final ChatResponseData? responseData;

  /// Identifica un mensaje del usuario ante el servidor. Un reintento
  /// reutiliza el mismo valor, así el servidor no lo ejecuta dos veces.
  final String? clientMessageId;

  /// true si el mensaje no se pudo enviar (o su respuesta no llegó).
  final bool failed;

  /// Ruta de la foto adjunta (solo en el mensaje de la foto del DNI).
  final String? attachmentPath;

  /// true si la persona lo envió tocando un botón de opción (no lo escribió).
  final bool fromOption;

  const ChatMessage({
    required this.sender,
    required this.text,
    this.responseData,
    this.clientMessageId,
    this.failed = false,
    this.attachmentPath,
    this.fromOption = false,
  });

  ChatMessage copyWith({bool? failed}) {
    return ChatMessage(
      sender: sender,
      text: text,
      responseData: responseData,
      clientMessageId: clientMessageId,
      failed: failed ?? this.failed,
      attachmentPath: attachmentPath,
      fromOption: fromOption,
    );
  }
}
