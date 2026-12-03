import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class RecordingHeroBanner extends StatelessWidget {
  const RecordingHeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.w(18),
        vertical: context.h(16),
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFEBF3FF), Color(0xFFD5E6FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.85),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF165DFF).withValues(alpha: 0.07),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // النصوص على اليسار تأخذ المساحة المتبقية بالكامل
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Record Your Voice',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: context.sp(18),
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                    height: 1.25,
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Turn It into ',
                        style: TextStyle(
                          fontSize: context.sp(18),
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0F172A),
                          height: 1.25,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Text',
                            style: TextStyle(
                              fontSize: context.sp(18),
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF165DFF),
                              height: 1.25,
                            ),
                          ),
                          Container(
                            height: 3,
                            width: context.w(38),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2B7FFF),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.h(8)),
                Text(
                  'Speak naturally, get accurate\ntext with AI.',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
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

          // رسمة الميكروفون والموجات الصوتية بأبعاد نسبية متناسقة
          const _VoiceMicIllustration(),
        ],
      ),
    );
  }
}

class _VoiceMicIllustration extends StatelessWidget {
  const _VoiceMicIllustration();

  static const List<double> _waveHeights = [
    10, 18, 30, 16, 26, 40, 22, 14, 24, 34, 18, 10,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.w(104),
      height: context.w(100),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // موجات صوتية في الخلفية
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_waveHeights.length, (i) {
              final isCenter = i >= 4 && i <= 7;
              return Container(
                width: context.w(3.2),
                height: context.w(_waveHeights[i]),
                decoration: BoxDecoration(
                  color: const Color(0xFF2B7FFF)
                      .withValues(alpha: isCenter ? 0.25 : 0.45),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),

          // دائرة هالة خفيفة حول الميكروفون
          Container(
            width: context.w(76),
            height: context.w(76),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.35),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.7),
                width: 1.5,
              ),
            ),
          ),

          // أيقونة الميكروفون ثلاثية الأبعاد
          Container(
            width: context.w(56),
            height: context.w(56),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF4B9BFF), Color(0xFF165DFF)],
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
              Icons.mic_rounded,
              color: Colors.white,
              size: context.w(30),
            ),
          ),
        ],
      ),
    );
  }
}