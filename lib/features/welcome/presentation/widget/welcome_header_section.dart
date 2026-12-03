import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/had_pen_logo_icon.dart';

class WelcomeHeaderSection extends StatelessWidget {
  const WelcomeHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double logoBoxSize = context.w(62).clamp(54.0, 72.0);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: logoBoxSize,
          height: logoBoxSize,
          decoration: BoxDecoration(
            color: const Color(0xFF111C2D),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Center(
            child: HadPenLogoIcon(),
          ),
        ),
        SizedBox(height: context.h(20)),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            'CircleTech',
            maxLines: 1,
            style: TextStyle(
              fontSize: context.sp(38),
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -1.0,
              height: 1.0,
            ),
          ),
        ),
        SizedBox(height: context.h(10)),
        Text(
          'Think on paper. Create without limits.',
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: context.sp(14.5),
            fontWeight: FontWeight.w400,
            color: const Color(0xFF8A99AD).withValues(alpha: 0.9),
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}