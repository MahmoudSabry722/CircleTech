import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/chat_prompt_entity.dart';

class AiWelcomePromptsCard extends StatelessWidget {
  final List<ChatPromptEntity> prompts;
  final ValueChanged<ChatPromptEntity> onPromptSelected;

  const AiWelcomePromptsCard({
    super.key,
    required this.prompts,
    required this.onPromptSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        context.w(16),
        context.h(18),
        context.w(16),
        context.h(18),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صف الترحيب (أيقونة الشات + Hello! 👋)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: context.w(42),
                height: context.w(36),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3B82F6), Color(0xFF165DFF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                    bottomLeft: Radius.circular(4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF165DFF).withValues(alpha: 0.22),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.more_horiz_rounded,
                  color: Colors.white,
                  size: context.w(23),
                ),
              ),
              SizedBox(width: context.w(10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello! 👋',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: context.sp(19.5),
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF0F172A),
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: context.h(3)),
                    Text(
                      "I'm your Smart OCR AI assistant.",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: context.sp(13.5),
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: context.h(12)),

          // النص التوضيحي محاذي تلقائياً تحت العنوان على كل مقاسات الشاشات
          Padding(
            padding: EdgeInsets.only(left: context.w(52)),
            child: Text(
              'You can ask me anything about your scanned documents, recordings, or general questions.',
              style: TextStyle(
                fontSize: context.sp(12.5),
                color: const Color(0xFF475569),
                height: 1.45,
              ),
            ),
          ),
          SizedBox(height: context.h(16)),

          // قائمة الأوامر السريعة الأربعة
          ...prompts.map(
                (prompt) => Padding(
              padding: EdgeInsets.only(bottom: context.h(10)),
              child: _PromptSuggestionTile(
                prompt: prompt,
                onTap: () => onPromptSelected(prompt),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PromptSuggestionTile extends StatelessWidget {
  final ChatPromptEntity prompt;
  final VoidCallback onTap;

  const _PromptSuggestionTile({
    required this.prompt,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: context.w(13),
          vertical: context.h(11),
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF3F6FC),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E9F7)),
        ),
        child: Row(
          children: [
            Icon(
              prompt.icon,
              size: context.w(19),
              color: const Color(0xFF1E3A8A),
            ),
            SizedBox(width: context.w(10)),
            Expanded(
              child: Text(
                prompt.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(13),
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ),
            SizedBox(width: context.w(6)),
            Icon(
              Icons.chevron_right_rounded,
              size: context.w(19),
              color: const Color(0xFF1E3A8A),
            ),
          ],
        ),
      ),
    );
  }
}