import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/punto/brand.dart';
import '../../../../core/widgets/punto/chat.dart';
import '../../../../core/widgets/punto/home.dart';
import '../../../../core/widgets/punto/lists.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../providers/ai_chat_notifier.dart';
import '../providers/campus_providers.dart';
import '../providers/campus_detection_provider.dart';
import '../widgets/chat_bubble.dart';

// ---------------------------------------------------------------------------
// Helpers de presentación (file-private)
// ---------------------------------------------------------------------------

void _openCampusPicker(
  BuildContext context,
  List<dynamic> campuses,
  int? selectedId,
  void Function(int?) onSelect,
) {
  showModalBottomSheet<void>(
    context: context,
    builder: (ctx) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
              child: Text(
                'Seleccionar campus',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ListTile(
              title: const Text('Todos'),
              leading: const Icon(Icons.public_rounded),
              selected: selectedId == null,
              selectedColor: AppColors.navy,
              onTap: () {
                Navigator.pop(ctx);
                onSelect(null);
              },
            ),
            for (final c in campuses)
              ListTile(
                title: Text(c.name as String),
                leading: const Icon(Icons.location_on_outlined),
                selected: selectedId == (c.id as int),
                selectedColor: AppColors.navy,
                onTap: () {
                  Navigator.pop(ctx);
                  onSelect(c.id as int);
                },
              ),
            const SizedBox(height: 8),
          ],
        ),
      );
    },
  );
}

// ---------------------------------------------------------------------------
// ChatScreen
// ---------------------------------------------------------------------------

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key, this.onGoToRequests});

  /// Callback para cambiar a la pestaña Solicitudes desde el panel de cuenta.
  final VoidCallback? onGoToRequests;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _textController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSend([String? text]) {
    final message = text ?? _textController.text;
    if (message.trim().isEmpty) return;
    ref.read(aiChatNotifierProvider.notifier).sendMessage(message);
    if (text == null) _textController.clear();
    _scrollToBottom();
  }

  void _openAccount() {
    final auth = ref.read(authNotifierProvider);
    final member = auth.member;
    final name = member?.name ?? '';
    final email = member?.email ?? '';

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: false,
      isScrollControlled: true,
      builder: (ctx) => AccountSheet(
        name: name,
        email: email,
        onRequests: () {
          Navigator.of(ctx).pop();
          widget.onGoToRequests?.call();
        },
        onSignOut: () {
          Navigator.of(ctx).pop();
          ref.read(authNotifierProvider.notifier).signOut();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(aiChatNotifierProvider);
    final hasMessages = chatState.messages.isNotEmpty;
    final auth = ref.watch(authNotifierProvider);
    final campusesAsync = ref.watch(campusListProvider);
    final selectedId = ref.watch(
      aiChatNotifierProvider.select((s) => s.selectedCampusId),
    );

    ref.listen(aiChatNotifierProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
      if (next.messages.length != previous?.messages.length) {
        _scrollToBottom();
      }
    });

    ref.listen(campusDetectionProvider, (previous, next) {
      next.whenData((state) {
        if (state is CampusDetectionSuccess) {
          ref.read(aiChatNotifierProvider.notifier).setCampus(state.campus.id);
        }
      });
    });

    ref.listen(authNotifierProvider, (previous, next) {
      if (next.error != null && next.error != previous?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error!)));
      }
    });

    final campusName = campusesAsync.maybeWhen(
      data: (list) {
        if (selectedId == null) return 'Campus';
        return list
            .firstWhere((c) => c.id == selectedId, orElse: () => list.first)
            .name;
      },
      orElse: () => 'Campus',
    );

    // --- Account button (compartido entre estado vacío y chat) ---
    final initial = (!auth.isLoading &&
            auth.isSignedIn &&
            (auth.member?.name.trim().isNotEmpty ?? false))
        ? auth.member!.name.trim().characters.first.toUpperCase()
        : null;

    // --- Estado vacío (sin mensajes) ---
    if (!hasMessages) {
      final campusWidget = GestureDetector(
        onTap: () => campusesAsync.whenData(
          (campuses) => _openCampusPicker(
            context,
            campuses,
            selectedId,
            (id) => ref.read(aiChatNotifierProvider.notifier).setCampus(id),
          ),
        ),
        child: CampusLabel(name: campusName, onDark: true),
      );

      final accountButton = AccountButton(
        initial: initial,
        loading: auth.isLoading,
        onDark: true,
        onPressed: auth.isLoading
            ? null
            : auth.isSignedIn
                ? _openAccount
                : () => ref.read(authNotifierProvider.notifier).signIn(),
      );

      return Scaffold(
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HomeHero(campus: campusWidget, account: accountButton),
                    HomeSuggestions(
                      onSelected: (text) => _handleSend(text),
                    ),
                  ],
                ),
              ),
            ),
            ChatInput(
              controller: _textController,
              onSend: () => _handleSend(),
              enabled: !chatState.isLoading,
            ),
          ],
        ),
      );
    }

    // --- Estado chat (con mensajes) ---
    final chatCampusWidget = GestureDetector(
      onTap: () => campusesAsync.whenData(
        (campuses) => _openCampusPicker(
          context,
          campuses,
          selectedId,
          (id) => ref.read(aiChatNotifierProvider.notifier).setCampus(id),
        ),
      ),
      child: CampusLabel(name: campusName),
    );
    final chatAccountButton = AccountButton(
      initial: initial,
      loading: auth.isLoading,
      onPressed: auth.isLoading
          ? null
          : auth.isSignedIn
              ? _openAccount
              : () => ref.read(authNotifierProvider.notifier).signIn(),
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: Column(
          children: [
            ChatHeader(campus: chatCampusWidget, account: chatAccountButton),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(vertical: 12),
                itemCount: chatState.messages.length,
                itemBuilder: (context, index) => ChatBubble(
                  message: chatState.messages[index],
                  isLatest: index == chatState.messages.length - 1,
                ),
              ),
            ),
            if (chatState.isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: MessageBubble(
                  isUser: false,
                  text: '',
                  child: _TypingDots(),
                ),
              ),
            ChatInput(
              controller: _textController,
              onSend: () => _handleSend(),
              enabled: !chatState.isLoading,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Indicador de escritura (tres puntos)
// ---------------------------------------------------------------------------

class _TypingDots extends StatelessWidget {
  const _TypingDots();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Dot(),
        const SizedBox(width: 5),
        _Dot(),
        const SizedBox(width: 5),
        _Dot(),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: AppColors.muted,
        shape: BoxShape.circle,
      ),
    );
  }
}
