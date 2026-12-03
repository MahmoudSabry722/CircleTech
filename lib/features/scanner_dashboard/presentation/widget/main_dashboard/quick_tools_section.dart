import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class QuickToolsSection extends StatelessWidget {
  final VoidCallback onExploreAllTap;
  final VoidCallback onScanDocTap;
  final VoidCallback onAddRecordingTap;
  final VoidCallback onAiChatTap;
  final VoidCallback onExportPdfTap;

  const QuickToolsSection({
    super.key,
    required this.onExploreAllTap,
    required this.onScanDocTap,
    required this.onAddRecordingTap,
    required this.onAiChatTap,
    required this.onExportPdfTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // عنوان القسم
        Row(
          children: [
            Icon(
              Icons.auto_awesome,
              color: const Color(0xFF165DFF),
              size: context.w(19),
            ),
            SizedBox(width: context.w(6)),
            Expanded(
              child: Text(
                'Quick Tools',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(16.5),
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                ),
              ),
            ),
            SizedBox(width: context.w(8)),
            InkWell(
              onTap: onExploreAllTap,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(4),
                  vertical: context.h(2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Explore All',
                      style: TextStyle(
                        color: const Color(0xFF165DFF),
                        fontSize: context.sp(12.5),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: context.w(2)),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: const Color(0xFF165DFF),
                      size: context.w(18),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: context.h(12)),

        // الكروت الأربعة بارتفاع موحد وعرض مرن
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _QuickToolCard(
                  icon: Icons.camera_alt_rounded,
                  iconColor: const Color(0xFF165DFF),
                  bgColor: const Color(0xFFEFF6FF),
                  borderColor: const Color(0xFFDBEAFE),
                  title: 'Scan Document',
                  subtitle: 'Capture & Extract',
                  onTap: onScanDocTap,
                ),
              ),
              SizedBox(width: context.w(7)),
              Expanded(
                child: _QuickToolCard(
                  icon: Icons.mic_rounded,
                  iconColor: const Color(0xFF7C3AED),
                  bgColor: const Color(0xFFF5F3FF),
                  borderColor: const Color(0xFFEDE9FE),
                  title: 'Add Recording',
                  subtitle: 'Voice to Text',
                  onTap: onAddRecordingTap,
                ),
              ),
              SizedBox(width: context.w(7)),
              Expanded(
                child: _QuickToolCard(
                  icon: Icons.chat_rounded,
                  iconColor: const Color(0xFF10B981),
                  bgColor: const Color(0xFFECFDF5),
                  borderColor: const Color(0xFFD1FAE5),
                  title: 'AI Chat Bot',
                  subtitle: 'Ask & Get Insights',
                  onTap: onAiChatTap,
                ),
              ),
              SizedBox(width: context.w(7)),
              Expanded(
                child: _QuickToolCard(
                  icon: Icons.picture_as_pdf_rounded,
                  iconColor: const Color(0xFFEF4444),
                  bgColor: const Color(0xFFFEF2F2),
                  borderColor: const Color(0xFFFEE2E2),
                  title: 'Export to PDF',
                  subtitle: 'Your Content',
                  onTap: onExportPdfTap,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickToolCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final Color borderColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickToolCard({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.borderColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(5),
          vertical: context.h(13),
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: iconColor, size: context.w(26)),
            SizedBox(height: context.h(9)),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                title,
                maxLines: 1,
                style: TextStyle(
                  fontSize: context.sp(11),
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                ),
              ),
            ),
            SizedBox(height: context.h(2)),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                subtitle,
                maxLines: 1,
                style: TextStyle(
                  fontSize: context.sp(9),
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF64748B),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}