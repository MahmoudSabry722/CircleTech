import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class OnboardingTiltedCardFrame extends StatelessWidget {
  final Widget topIcon;
  final Widget content;
  final IconData badgeIcon;
  final String badgeText;

  const OnboardingTiltedCardFrame({
    super.key,
    required this.topIcon,
    required this.content,
    required this.badgeIcon,
    required this.badgeText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.w(12),
        vertical: context.h(10),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const RadialGradient(
          center: Alignment.center,
          radius: 0.85,
          colors: [
            Color(0xFFDCEBFA),
            Color(0xFFF2F7FC),
          ],
        ),
      ),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(
            width: context.w(282),
            height: context.w(322),
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // الكارت الخلفي المائل
                Transform.rotate(
                  angle: -0.10,
                  child: Container(
                    width: context.w(232),
                    height: context.w(288),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD0E3F8).withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.6),
                        width: 1,
                      ),
                    ),
                  ),
                ),

                // الكارت الأمامي الأبيض
                Transform.rotate(
                  angle: 0.04,
                  child: Container(
                    width: context.w(246),
                    height: context.w(298),
                    padding: EdgeInsets.all(context.w(20)),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                          color:
                          const Color(0xFF1E56A0).withValues(alpha: 0.08),
                          blurRadius: 30,
                          offset: const Offset(0, 14),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: context.w(46),
                          height: context.w(46),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A1220),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF0A1220)
                                    .withValues(alpha: 0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Center(child: topIcon),
                        ),
                        Expanded(child: content),
                      ],
                    ),
                  ),
                ),

                // الشارة العائمة أسفل اليمين
                Positioned(
                  right: context.w(4),
                  bottom: context.w(12),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.w(13),
                      vertical: context.w(9),
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A1220),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color:
                          const Color(0xFF0A1220).withValues(alpha: 0.25),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          badgeIcon,
                          color: Colors.white,
                          size: context.w(15),
                        ),
                        SizedBox(width: context.w(7)),
                        Text(
                          badgeText,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: context.sp(11.5),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}