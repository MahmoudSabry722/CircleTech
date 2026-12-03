import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import '../../../domain/entities/scanned_document_entity.dart';

class RecentDocumentCard extends StatelessWidget {
  final ScannedDocumentEntity document;
  final VoidCallback onEditTap;
  final VoidCallback onSummarizeTap;
  final VoidCallback onExportPdfTap;
  final VoidCallback onMoreTap;

  const RecentDocumentCard({
    super.key,
    required this.document,
    required this.onEditTap,
    required this.onSummarizeTap,
    required this.onExportPdfTap,
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.w(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. صورة مصغرة للورقة المسطرة على اليسار
          _buildNotebookThumbnail(context),
          SizedBox(width: context.w(10)),

          // 2. تفاصيل المستند وأزرار الإجراءات
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // العنوان وشارة الدقة
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        document.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: context.sp(15),
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    SizedBox(width: context.w(6)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.w(7),
                        vertical: context.h(3),
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            color: const Color(0xFF15803D),
                            size: context.w(11.5),
                          ),
                          SizedBox(width: context.w(3)),
                          Text(
                            '${document.accuracy}% accurate',
                            style: TextStyle(
                              color: const Color(0xFF15803D),
                              fontSize: context.sp(9.5),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.h(5)),

                // مقتطف النص
                Text(
                  document.previewText,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: context.sp(12.5),
                    color: const Color(0xFF475569),
                    height: 1.35,
                  ),
                ),
                SizedBox(height: context.h(7)),

                // التاريخ والوقت
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: context.w(12),
                      color: const Color(0xFF64748B),
                    ),
                    SizedBox(width: context.w(5)),
                    Expanded(
                      child: Text(
                        document.formattedDate,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: context.sp(11),
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.h(10)),

                // شريط الأزرار السفلي (Edit, Summarize, Export PDF, ...)
                Row(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _ActionPillButton(
                              icon: Icons.edit_outlined,
                              iconColor: const Color(0xFF334155),
                              label: 'Edit',
                              onTap: onEditTap,
                            ),
                            SizedBox(width: context.w(6)),
                            _ActionPillButton(
                              icon: Icons.auto_awesome,
                              iconColor: const Color(0xFF165DFF),
                              label: 'Summarize',
                              onTap: onSummarizeTap,
                            ),
                            SizedBox(width: context.w(6)),
                            _ActionPillButton(
                              icon: Icons.picture_as_pdf_rounded,
                              iconColor: const Color(0xFFEF4444),
                              label: 'Export PDF',
                              onTap: onExportPdfTap,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: context.w(6)),
                    InkWell(
                      onTap: onMoreTap,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: context.w(28),
                        height: context.w(28),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Icon(
                          Icons.more_horiz_rounded,
                          size: context.w(16),
                          color: const Color(0xFF475569),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotebookThumbnail(BuildContext context) {
    return Container(
      width: context.w(80),
      height: context.h(100),
      padding: EdgeInsets.all(context.w(8)),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F6F0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                document.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(9.5),
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1E3A8A),
                  decoration: TextDecoration.underline,
                ),
              ),
              SizedBox(height: context.h(5)),
              Text(
                '• Research\n• Design\n• Development\n• Testing',
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: context.sp(8),
                  color: const Color(0xFF334155),
                  height: 1.45,
                ),
              ),
            ],
          ),
          // أيقونة المسح الدائرية أسفل يمين الصورة المصغرة
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: context.w(22),
              height: context.w(22),
              decoration: BoxDecoration(
                color: const Color(0xFF334155).withValues(alpha: 0.85),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.qr_code_scanner_rounded,
                color: Colors.white,
                size: context.w(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionPillButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  const _ActionPillButton({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(9),
          vertical: context.h(6),
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: context.w(13), color: iconColor),
            SizedBox(width: context.w(4)),
            Text(
              label,
              style: TextStyle(
                fontSize: context.sp(11),
                fontWeight: FontWeight.w600,
                color: const Color(0xFF334155),
              ),
            ),
          ],
        ),
      ),
    );
  }
}