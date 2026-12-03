import 'package:flutter/material.dart';

class ChatPromptEntity {
  final String id;
  final String title;
  final IconData icon;

  const ChatPromptEntity({
    required this.id,
    required this.title,
    required this.icon,
  });

  static List<ChatPromptEntity> get defaultPrompts => const [
    ChatPromptEntity(
      id: 'summarize',
      title: 'Summarize this document',
      icon: Icons.description_outlined,
    ),
    ChatPromptEntity(
      id: 'answer',
      title: 'Answer my question',
      icon: Icons.help_outline_rounded,
    ),
    ChatPromptEntity(
      id: 'pdf',
      title: 'Convert this to PDF',
      icon: Icons.format_list_bulleted_rounded,
    ),
    ChatPromptEntity(
      id: 'notes',
      title: 'Give me study notes',
      icon: Icons.lightbulb_outline_rounded,
    ),
  ];
}