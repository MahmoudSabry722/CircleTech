import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/had_pen_logo_icon.dart';

class AuthHeaderSection extends StatelessWidget {
  const AuthHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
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
        SizedBox(height: context.h(24)),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            'SMARTER INK  ·  CLEARER THINKING',
            maxLines: 1,
            style: TextStyle(
              fontSize: context.sp(11.5),
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2B7FFF),
              letterSpacing: 1.5,
            ),
          ),
        ),
        SizedBox(height: context.h(12)),
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: context.sp(33),
              fontWeight: FontWeight.w800,
              height: 1.12,
              letterSpacing: -1.0,
            ),
            children: const [
              TextSpan(
                text: 'Your ideas,\n',
                style: TextStyle(color: Color(0xFF0A1220)),
              ),
              TextSpan(
                text: 'instantly digital.',
                style: TextStyle(color: Color(0xFF388BF2)),
              ),
            ],
          ),
        ),
        SizedBox(height: context.h(14)),
        Text(
          'Capture any page or connect your CircleTech smart pen.\nOne place for every thought.',
          style: TextStyle(
            fontSize: context.sp(14),
            fontWeight: FontWeight.w400,
            color: const Color(0xFF64748B),
            height: 1.45,
          ),
        ),
      ],
    );
  }
}