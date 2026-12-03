import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/had_pen_logo_icon.dart';

class OnboardingTopBar extends StatelessWidget {
  final VoidCallback onSkip;

  const OnboardingTopBar({
    super.key,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              const HadPenLogoIcon(),
              SizedBox(width: context.w(10)),
              Flexible(
                child: Text(
                  'CircleTech',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: context.sp(22),
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0A1220),
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: onSkip,
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF6C7E95),
            padding: EdgeInsets.symmetric(
              horizontal: context.w(8),
              vertical: context.h(4),
            ),
          ),
          child: Text(
            'Skip',
            style: TextStyle(
              fontSize: context.sp(15),
              fontWeight: FontWeight.w500,
              color: const Color(0xFF6C7E95),
            ),
          ),
        ),
      ],
    );
  }
}