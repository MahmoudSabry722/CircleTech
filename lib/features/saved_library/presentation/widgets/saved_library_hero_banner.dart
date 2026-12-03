import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class SavedLibraryHeroBanner extends StatelessWidget {
  const SavedLibraryHeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        context.w(18),
        context.h(16),
        context.w(14),
        context.h(16),
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFEBF3FF), Color(0xFFD5E6FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.85),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF165DFF).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: context.sp(18.5),
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0F172A),
                      height: 1.25,
                    ),
                    children: const [
                      TextSpan(text: 'All Your Scans\nin '),
                      TextSpan(
                        text: 'One Place',
                        style: TextStyle(color: Color(0xFF165DFF)),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.h(8)),
                Text(
                  'Access, manage and export\nyour documents anytime.',
                  style: TextStyle(
                    fontSize: context.sp(12),
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF475569),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: context.w(8)),
          const _OrganizedFolderIllustration(),
        ],
      ),
    );
  }
}

class _OrganizedFolderIllustration extends StatelessWidget {
  const _OrganizedFolderIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.w(102),
      height: context.w(104),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // ظل ناعم تحت المجلد
          Positioned(
            bottom: context.w(4),
            child: Container(
              width: context.w(86),
              height: context.w(14),
              decoration: BoxDecoration(
                color: const Color(0xFF165DFF).withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          // ظهر المجلد الخلفي
          Positioned(
            top: context.w(22),
            child: Container(
              width: context.w(82),
              height: context.w(64),
              decoration: BoxDecoration(
                color: const Color(0xFF2B7FFF),
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          // ورقة المستند البيضاء البارزة من المجلد
          Positioned(
            top: context.w(4),
            child: Transform.rotate(
              angle: 0.08,
              child: Container(
                width: context.w(46),
                height: context.w(52),
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(7),
                  vertical: context.w(9),
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0F172A).withValues(alpha: 0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                    4,
                        (_) => Container(
                      height: 3,
                      decoration: BoxDecoration(
                        color: const Color(0xFF93C5FD),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // واجهة المجلد الأمامية المتدرجة
          Positioned(
            bottom: context.w(12),
            child: Container(
              width: context.w(84),
              height: context.w(54),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4292FF), Color(0xFF165DFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF165DFF).withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
            ),
          ),

          // شارة الصح الدائرية على اليمين
          Positioned(
            right: context.w(2),
            bottom: context.w(16),
            child: Container(
              width: context.w(36),
              height: context.w(36),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF38BDF8), Color(0xFF165DFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF165DFF).withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: context.w(19),
              ),
            ),
          ),
        ],
      ),
    );
  }
}