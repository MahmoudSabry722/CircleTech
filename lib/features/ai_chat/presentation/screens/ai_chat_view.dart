import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/chat_message_entity.dart';
import '../../domain/entities/chat_prompt_entity.dart';
import '../widgets/ai_chat_header.dart';
import '../widgets/ai_chat_hero_banner.dart';
import '../widgets/ai_chat_input_bar.dart';
import '../widgets/ai_chat_message_bubble.dart';
import '../widgets/ai_welcome_prompts_card.dart';

class AiChatView extends StatefulWidget {
  const AiChatView({super.key});

  @override
  State<AiChatView> createState() => _AiChatViewState();
}

class _AiChatViewState extends State<AiChatView> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessageEntity> _messages = [];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessageEntity(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: trimmed,
          isUser: true,
          timestamp: DateTime.now(),
        ),
      );
      _messages.add(
        ChatMessageEntity(
          id: '${DateTime.now().millisecondsSinceEpoch}_ai',
          text: 'Got it! Once AI logic is connected, I will process: "$trimmed"',
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );
    });

    _messageController.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showComingSoonToast(String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$label — جاهز لربط الـ Logic!',
          style: TextStyle(fontSize: context.sp(13)),
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // الجزء القابل للتمرير (الهيدر + البانر + كارت الترحيب + الرسائل)
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(
                context.w(16),
                context.h(14),
                context.w(16),
                context.h(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AiChatHeader(
                    onSettingsTap: () =>
                        _showComingSoonToast('AI Chat Settings'),
                  ),
                  SizedBox(height: context.h(16)),

                  const AiChatHeroBanner(),
                  SizedBox(height: context.h(16)),

                  AiWelcomePromptsCard(
                    prompts: ChatPromptEntity.defaultPrompts,
                    onPromptSelected: (prompt) => _sendMessage(prompt.title),
                  ),

                  if (_messages.isNotEmpty) ...[
                    SizedBox(height: context.h(16)),
                    ..._messages.map(
                          (msg) => AiChatMessageBubble(message: msg),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // شريط كتابة الرسالة المثبت في الأسفل فوق الـ BottomNavBar
          AiChatInputBar(
            controller: _messageController,
            onAttachTap: () => _showComingSoonToast('Attach Document / Audio'),
            onSendTap: () => _sendMessage(_messageController.text),
          ),
        ],
      ),
    );
  }
}