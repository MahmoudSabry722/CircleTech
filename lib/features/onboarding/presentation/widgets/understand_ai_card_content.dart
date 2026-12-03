import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'onboarding_tilted_card_frame.dart';

class UnderstandAiCardContent extends StatelessWidget {
  const UnderstandAiCardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingTiltedCardFrame(
      topIcon: Icon(
        Icons.auto_awesome_outlined,
        color: Colors.white,
        size: context.w(21),
      ),
      badgeIcon: Icons.auto_awesome_outlined,
      badgeText: 'Ready to study',
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const _AiActionRow(
            icon: Icons.text_fields_rounded,
            label: 'Lecture summarized',
          ),
          SizedBox(height: context.w(9)),
          const _AiActionRow(
            icon: Icons.category_outlined,
            label: 'Diagram explained',
          ),
          SizedBox(height: context.w(9)),
          const _AiActionRow(
            icon: Icons.auto_fix_high_rounded,
            label: 'Study guide created',
          ),
        ],
      ),
    );
  }
}

class _AiActionRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _AiActionRow({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.w(11),
        vertical: context.w(9.5),
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF388BF2),
            size: context.w(15.5),
          ),
          SizedBox(width: context.w(9)),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: context.sp(10.5),
                fontWeight: FontWeight.w600,
                color: const Color(0xFF475569),
              ),
            ),
          ),
          SizedBox(width: context.w(4)),
          Icon(
            Icons.check_rounded,
            color: const Color(0xFF22C55E),
            size: context.w(15.5),
          ),
        ],
      ),
    );
  }
}