import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class AiChatPromoBanner extends StatelessWidget {
  final VoidCallback onTryAiChatTap;

  const AiChatPromoBanner({
    super.key,
    required this.onTryAiChatTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.w(12),
        vertical: context.h(13),
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFEBF3FF), Color(0xFFDCEBFF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD0E2FF)),
      ),
      child: Row(
        children: [
          // أيقونة الروبوت التفاعلية
          const _FriendlyRobotAvatar(),
          SizedBox(width: context.w(10)),

          // النص الترويجي
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Chat with your documents!',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: context.sp(13.5),
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                SizedBox(height: context.h(3)),
                Text(
                  'Get instant answers, summaries\nand more with AI Chat Bot.',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: context.sp(11),
                    color: const Color(0xFF475569),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: context.w(8)),

          // زر Try AI Chat
          InkWell(
            onTap: onTryAiChatTap,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.w(10),
                vertical: context.h(8),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF93C5FD), width: 1.2),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Try AI Chat',
                      style: TextStyle(
                        color: const Color(0xFF165DFF),
                        fontSize: context.sp(11.5),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: context.w(4)),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: const Color(0xFF165DFF),
                      size: context.w(13.5),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FriendlyRobotAvatar extends StatelessWidget {
  const _FriendlyRobotAvatar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.w(50),
      height: context.w(50),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF165DFF).withValues(alpha: 0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: context.w(36),
            height: context.w(26),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF93C5FD), width: 2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(
                  Icons.circle,
                  color: const Color(0xFF38BDF8),
                  size: context.w(6.5),
                ),
                Icon(
                  Icons.circle,
                  color: const Color(0xFF38BDF8),
                  size: context.w(6.5),
                ),
              ],
            ),
          ),
          Positioned(
            top: context.w(3.5),
            child: Icon(
              Icons.wifi_tethering,
              color: const Color(0xFF165DFF),
              size: context.w(11.5),
            ),
          ),
        ],
      ),
    );
  }
}