import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class GoogleAuthSection extends StatefulWidget {
  final VoidCallback onGoogleTap;

  const GoogleAuthSection({
    super.key,
    required this.onGoogleTap,
  });

  @override
  State<GoogleAuthSection> createState() => _GoogleAuthSectionState();
}

class _GoogleAuthSectionState extends State<GoogleAuthSection> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(
              child: Divider(
                color: Color(0xFFE2E8F0),
                thickness: 1,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.w(14)),
              child: Text(
                'or continue with',
                style: TextStyle(
                  fontSize: context.sp(12.5),
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF94A3B8),
                ),
              ),
            ),
            const Expanded(
              child: Divider(
                color: Color(0xFFE2E8F0),
                thickness: 1,
              ),
            ),
          ],
        ),
        SizedBox(height: context.h(18)),
        AnimatedScale(
          scale: _isPressed ? 0.97 : 1.0,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOutCubic,
          child: Container(
            height: context.h(56).clamp(50.0, 62.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0A1220).withValues(alpha: 0.03),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(
                  color: _isPressed
                      ? const Color(0xFF388BF2)
                      : const Color(0xFFE2E8F0),
                  width: 1.2,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: widget.onGoogleTap,
                onHighlightChanged: (value) {
                  setState(() => _isPressed = value);
                },
                splashColor: const Color(0xFF388BF2).withValues(alpha: 0.12),
                highlightColor: const Color(0xFF388BF2).withValues(alpha: 0.06),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.w(18)),
                  child: Row(
                    children: [
                      Text(
                        'G',
                        style: TextStyle(
                          fontSize: context.sp(21),
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0A1220),
                        ),
                      ),
                      SizedBox(width: context.w(14)),
                      Expanded(
                        child: Text(
                          'Continue with Google',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: context.sp(15),
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF0A1220),
                          ),
                        ),
                      ),
                      Icon(
                        Icons.cloud_outlined,
                        color: const Color(0xFF475569),
                        size: context.w(20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: context.h(18)),
        Text(
          "By continuing, you agree to CircleTech's Terms & Privacy.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: context.sp(11.5),
            fontWeight: FontWeight.w400,
            color: const Color(0xFF94A3B8),
          ),
        ),
      ],
    );
  }
}