import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class AiChatInputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onAttachTap;
  final VoidCallback onSendTap;

  const AiChatInputBar({
    super.key,
    required this.controller,
    required this.onAttachTap,
    required this.onSendTap,
  });

  @override
  Widget build(BuildContext context) {
    final double attachBtnSize = context.w(38).clamp(34.0, 44.0);
    final double sendBtnSize = context.w(40).clamp(36.0, 46.0);

    return Container(
      margin: EdgeInsets.fromLTRB(
        context.w(16),
        context.h(6),
        context.w(16),
        context.h(12),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: context.w(8),
        vertical: context.h(6),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF165DFF).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // زر إرفاق مستند/صورة
          InkWell(
            onTap: onAttachTap,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              width: attachBtnSize,
              height: attachBtnSize,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F6FC),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE2E9F7)),
              ),
              child: Icon(
                Icons.attach_file_rounded,
                color: const Color(0xFF475569),
                size: context.w(19).clamp(17.0, 22.0),
              ),
            ),
          ),
          SizedBox(width: context.w(8)),

          // حقل كتابة الرسالة
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: context.w(14)),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F6FC),
                borderRadius: BorderRadius.circular(22),
              ),
              child: TextField(
                controller: controller,
                minLines: 1,
                maxLines: 3,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSendTap(),
                style: TextStyle(
                  fontSize: context.sp(13.5),
                  color: const Color(0xFF0F172A),
                ),
                decoration: InputDecoration(
                  hintText: 'Type your message...',
                  hintStyle: TextStyle(
                    fontSize: context.sp(13.5),
                    color: const Color(0xFF94A3B8),
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: context.h(10),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: context.w(8)),

          // زر الإرسال الأزرق
          InkWell(
            onTap: onSendTap,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              width: sendBtnSize,
              height: sendBtnSize,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2B7FFF), Color(0xFF165DFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF165DFF).withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: context.w(18.5).clamp(16.0, 21.0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}