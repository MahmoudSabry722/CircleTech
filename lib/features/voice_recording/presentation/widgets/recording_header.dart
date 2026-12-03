import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class RecordingHeader extends StatelessWidget {
  final VoidCallback onSettingsTap;

  const RecordingHeader({
    super.key,
    required this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    final double logoBoxSize = context.w(42).clamp(38.0, 48.0);
    final double settingsBtnSize = context.w(40).clamp(36.0, 46.0);

    return Row(
      children: [
        // أيقونة التطبيق الزرقاء
        Container(
          width: logoBoxSize,
          height: logoBoxSize,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2B7FFF), Color(0xFF165DFF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(13),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF165DFF).withValues(alpha: 0.25),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.qr_code_scanner_rounded,
            color: Colors.white,
            size: context.w(23).clamp(20.0, 26.0),
          ),
        ),
        SizedBox(width: context.w(10)),

        // الاسم والوصف الخاص بمسار التسجيل
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Smart OCR',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(18.5),
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: context.h(1)),
              Text(
                'Record • Convert • Organize',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(11.5),
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF475569),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: context.w(8)),

        // زر الإعدادات الدائري على اليمين
        InkWell(
          onTap: onSettingsTap,
          borderRadius: BorderRadius.circular(22),
          child: Container(
            width: settingsBtnSize,
            height: settingsBtnSize,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A).withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.settings_outlined,
              color: const Color(0xFF1E293B),
              size: context.w(20).clamp(18.0, 23.0),
            ),
          ),
        ),
      ],
    );
  }
}