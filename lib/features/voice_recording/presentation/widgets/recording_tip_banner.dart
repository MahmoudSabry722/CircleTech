import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class RecordingTipBanner extends StatelessWidget {
  final VoidCallback onTryAiChatTap;

  const RecordingTipBanner({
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
          colors: [Color(0xFFEBF3FF), Color(0xFFE0ECFF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD0E2FF)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lightbulb_outline_rounded,
            color: const Color(0xFF165DFF),
            size: context.w(26),
          ),
          SizedBox(width: context.w(10)),
          Expanded(
            child: Text(
              'Tip: You can edit, summarize,\nand export your recordings!',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: context.sp(12),
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
                height: 1.35,
              ),
            ),
          ),
          SizedBox(width: context.w(8)),
          InkWell(
            onTap: onTryAiChatTap,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.w(11),
                vertical: context.h(8),
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2B7FFF), Color(0xFF165DFF)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF165DFF).withValues(alpha: 0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Try AI Chat',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: context.sp(11.5),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: context.w(4)),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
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