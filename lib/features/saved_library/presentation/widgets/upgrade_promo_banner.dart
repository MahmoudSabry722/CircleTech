import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class UpgradePromoBanner extends StatelessWidget {
  final VoidCallback onUpgradeTap;

  const UpgradePromoBanner({
    super.key,
    required this.onUpgradeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.w(12),
        vertical: context.h(12),
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFEBF3FF), Color(0xFFDCEBFF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFCEE0FF)),
      ),
      child: Row(
        children: [
          // أيقونة الروبوت الصغير مع النجمة الذهبية
          SizedBox(
            width: context.w(46),
            height: context.w(46),
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: context.w(42),
                  height: context.w(42),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF165DFF).withValues(alpha: 0.14),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.smart_toy_rounded,
                    color: const Color(0xFF165DFF),
                    size: context.w(24),
                  ),
                ),
                Positioned(
                  right: -context.w(2),
                  bottom: 0,
                  child: Icon(
                    Icons.star_rounded,
                    color: const Color(0xFFF59E0B),
                    size: context.w(17),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: context.w(10)),

          // النصوص
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Need more? 💡',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: context.sp(13.5),
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                SizedBox(height: context.h(2)),
                Text(
                  'Unlock advanced features like cloud sync and unlimited storage.',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: context.sp(10.5),
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF475569),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: context.w(8)),

          // زر Upgrade
          InkWell(
            onTap: onUpgradeTap,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.w(10),
                vertical: context.h(8),
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2B7FFF), Color(0xFF165DFF)],
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF165DFF).withValues(alpha: 0.28),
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
                    Icon(
                      Icons.workspace_premium_rounded,
                      color: Colors.white,
                      size: context.w(14),
                    ),
                    SizedBox(width: context.w(4)),
                    Text(
                      'Upgrade',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: context.sp(11.5),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: context.w(3)),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: context.w(12.5),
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