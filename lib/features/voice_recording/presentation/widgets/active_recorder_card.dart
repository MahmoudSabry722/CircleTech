import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class ActiveRecorderCard extends StatelessWidget {
  final bool isRecording;
  final String formattedDuration;
  final VoidCallback onToggleRecordTap;
  final VoidCallback onStopTap;

  const ActiveRecorderCard({
    super.key,
    required this.isRecording,
    required this.formattedDuration,
    required this.onToggleRecordTap,
    required this.onStopTap,
  });

  static const List<double> _waveformBars = [
    6, 10, 8, 16, 24, 12, 18, 10, 22, 30, 14, 20, 28, 16, 26,
    18, 32, 22, 14, 24, 28, 16, 22, 12, 34, 20, 14, 18, 26, 12, 16, 8, 6,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        context.w(18),
        context.h(16),
        context.w(18),
        context.h(18),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // 1. شارة الحالة العلوية (Recording...)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: context.w(14),
              vertical: context.h(6),
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: context.w(8),
                  height: context.w(8),
                  decoration: BoxDecoration(
                    color: isRecording
                        ? const Color(0xFF165DFF)
                        : const Color(0xFF94A3B8),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: context.w(8)),
                Flexible(
                  child: Text(
                    isRecording ? 'Recording...' : 'Paused',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: isRecording
                          ? const Color(0xFF165DFF)
                          : const Color(0xFF64748B),
                      fontSize: context.sp(12.5),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: context.h(18)),

          // 2. زر التسجيل/الإيقاف المؤقت الدائري مع الهالات
          GestureDetector(
            onTap: onToggleRecordTap,
            child: Container(
              width: context.w(108),
              height: context.w(108),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF165DFF).withValues(alpha: 0.06),
              ),
              alignment: Alignment.center,
              child: Container(
                width: context.w(88),
                height: context.w(88),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF165DFF).withValues(alpha: 0.14),
                ),
                alignment: Alignment.center,
                child: Container(
                  width: context.w(68),
                  height: context.w(68),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2B7FFF), Color(0xFF165DFF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF165DFF).withValues(alpha: 0.35),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(
                    isRecording ? Icons.pause_rounded : Icons.mic_rounded,
                    color: Colors.white,
                    size: context.w(34),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: context.h(14)),

          // 3. العداد الرقمي
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              formattedDuration,
              maxLines: 1,
              style: TextStyle(
                fontSize: context.sp(24),
                fontWeight: FontWeight.w800,
                color: const Color(0xFF0F172A),
                letterSpacing: 1.0,
              ),
            ),
          ),
          SizedBox(height: context.h(14)),

          // 4. شكل الموجة الصوتية (Waveform) محمي ضد الـ Overflow على أي عرض
          SizedBox(
            height: context.h(36),
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_waveformBars.length, (index) {
                  final double distanceFromCenter =
                      (index - _waveformBars.length / 2).abs() /
                          (_waveformBars.length / 2);
                  final double opacity =
                  (1.0 - (distanceFromCenter * 0.65)).clamp(0.25, 1.0);

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: context.w(2)),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: context.w(3),
                      height: isRecording
                          ? context.h(_waveformBars[index])
                          : context.h(6),
                      decoration: BoxDecoration(
                        color:
                        const Color(0xFF165DFF).withValues(alpha: opacity),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          SizedBox(height: context.h(18)),

          // 5. زر إيقاف التسجيل (Stop Recording)
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onStopTap,
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFF4F7FC),
                side: const BorderSide(color: Color(0xFFDCE6F5)),
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(16),
                  vertical: context.h(13),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: context.w(14),
                    height: context.w(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(3.5),
                    ),
                  ),
                  SizedBox(width: context.w(10)),
                  Flexible(
                    child: Text(
                      'Stop Recording',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFF0F172A),
                        fontSize: context.sp(14.5),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}