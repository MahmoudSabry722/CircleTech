import 'dart:math' as math;
import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class DashboardHeroBanner extends StatelessWidget {
  final VoidCallback onStartScanningTap;

  const DashboardHeroBanner({
    super.key,
    required this.onStartScanningTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.w(16)),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE9F2FF), Color(0xFFD5E6FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.8),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF165DFF).withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // النصوص وزر البدء على اليسار (ياخد المساحة المتبقية بالكامل)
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
                      TextSpan(text: 'Turn Your\nHandwritten Notes\ninto '),
                      TextSpan(
                        text: 'Editable Text',
                        style: TextStyle(color: Color(0xFF165DFF)),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.h(8)),
                Text(
                  'Scan, Edit, Summarize,\nand Export to PDF',
                  style: TextStyle(
                    fontSize: context.sp(12),
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF475569),
                    height: 1.35,
                  ),
                ),
                SizedBox(height: context.h(14)),
                InkWell(
                  onTap: onStartScanningTap,
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.w(14),
                      vertical: context.h(10),
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2B7FFF), Color(0xFF165DFF)],
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF165DFF).withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.white,
                            size: context.w(17),
                          ),
                          SizedBox(width: context.w(7)),
                          Text(
                            'Start Scanning',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: context.sp(12.5),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: context.w(6)),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: context.w(15),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: context.w(8)),

          // رسمة الورقة الممسوحة ضوئياً على اليمين بحجم نسبي مرن
          const _OcrDocumentIllustration(),
        ],
      ),
    );
  }
}

class _OcrDocumentIllustration extends StatelessWidget {
  const _OcrDocumentIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.w(104),
      height: context.h(138),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // الورقة المائلة بخطوط الكتابة
          Transform.rotate(
            angle: 0.08,
            child: Container(
              width: context.w(88),
              height: context.h(114),
              padding: EdgeInsets.all(context.w(9)),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF165DFF).withValues(alpha: 0.16),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  7,
                      (index) => Container(
                    height: 3,
                    width: index % 2 == 0 ? context.w(64) : context.w(48),
                    decoration: BoxDecoration(
                      color: index == 3
                          ? const Color(0xFF2B7FFF)
                          : const Color(0xFF93C5FD),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // خط المسح الضوئي المتوهج (Laser Scan Line)
          Container(
            width: context.w(102),
            height: 3,
            decoration: BoxDecoration(
              color: const Color(0xFF38BDF8),
              borderRadius: BorderRadius.circular(4),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF38BDF8).withValues(alpha: 0.8),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),

          // شارة OCR العائمة أعلى اليمين
          Positioned(
            top: 0,
            right: -2,
            child: Transform.rotate(
              angle: -math.pi / 16,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(7),
                  vertical: context.h(4),
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF165DFF).withValues(alpha: 0.18),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  'OCR',
                  style: TextStyle(
                    color: const Color(0xFF165DFF),
                    fontSize: context.sp(10.5),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
          ),

          // نجمة لامعة
          Positioned(
            bottom: context.h(16),
            right: 0,
            child: Icon(
              Icons.auto_awesome,
              color: const Color(0xFF38BDF8),
              size: context.w(17),
            ),
          ),
        ],
      ),
    );
  }
}