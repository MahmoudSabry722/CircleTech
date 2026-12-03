import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/custom_elevated_button.dart';

class WelcomeBottomActionSection extends StatelessWidget {
  final VoidCallback onPressed;

  const WelcomeBottomActionSection({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_awesome_outlined,
              color: const Color(0xFF6C85A6),
              size: context.w(16),
            ),
            SizedBox(width: context.w(8)),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'AI-POWERED SMART INK',
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: context.sp(11.5),
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6C85A6).withValues(alpha: 0.9),
                    letterSpacing: 2.0,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: context.h(18)),
        CustomElevatedButton(
          text: 'Discover CircleTech',
          height: context.h(54).clamp(48.0, 60.0),
          suffixIcon: Icons.arrow_forward_rounded,
          onPressed: onPressed,
        ),
      ],
    );
  }
}