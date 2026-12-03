import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/voice_recording_entity.dart';

class RecentRecordingCard extends StatelessWidget {
  final VoiceRecordingEntity recording;
  final VoidCallback onViewTextTap;
  final VoidCallback onSummarizeTap;
  final VoidCallback onExportPdfTap;
  final VoidCallback onShareTap;
  final VoidCallback onMoreTap;

  const RecentRecordingCard({
    super.key,
    required this.recording,
    required this.onViewTextTap,
    required this.onSummarizeTap,
    required this.onExportPdfTap,
    required this.onShareTap,
    required this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.w(13)),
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
      child: Column(
        children: [
          // الصف العلوي: أيقونة المايك + التفاصيل + شارة الدقة + خيارات
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: context.w(50),
                height: context.w(50),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  Icons.mic_none_rounded,
                  color: const Color(0xFF165DFF),
                  size: context.w(26),
                ),
              ),
              SizedBox(width: context.w(10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            recording.title,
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
                                '${recording.accuracy}% accurate',
                                style: TextStyle(
                                  color: const Color(0xFF15803D),
                                  fontSize: context.sp(9.5),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: context.w(2)),
                        InkWell(
                          onTap: onMoreTap,
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: EdgeInsets.all(context.w(2)),
                            child: Icon(
                              Icons.more_vert_rounded,
                              size: context.w(18),
                              color: const Color(0xFF475569),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.h(4)),
                    Text(
                      recording.transcriptPreview,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: context.sp(12.5),
                        color: const Color(0xFF475569),
                      ),
                    ),
                    SizedBox(height: context.h(5)),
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
                            recording.formattedDate,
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
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: context.h(12)),

          // الصف السفلي: أزرار الإجراءات + زر المشاركة (مرن بالكامل ضد الـ Overflow)
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _RecordingActionPill(
                        icon: Icons.description_outlined,
                        iconColor: const Color(0xFF334155),
                        label: 'View Text',
                        onTap: onViewTextTap,
                      ),
                      SizedBox(width: context.w(6)),
                      _RecordingActionPill(
                        icon: Icons.auto_fix_high_rounded,
                        iconColor: const Color(0xFF165DFF),
                        label: 'Summarize',
                        onTap: onSummarizeTap,
                      ),
                      SizedBox(width: context.w(6)),
                      _RecordingActionPill(
                        icon: Icons.picture_as_pdf_rounded,
                        iconColor: const Color(0xFFEF4444),
                        label: 'Export PDF',
                        onTap: onExportPdfTap,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: context.w(8)),
              InkWell(
                onTap: onShareTap,
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  width: context.w(32),
                  height: context.w(32),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Icon(
                    Icons.share_outlined,
                    size: context.w(16),
                    color: const Color(0xFF334155),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecordingActionPill extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  const _RecordingActionPill({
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
          horizontal: context.w(10),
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
            Icon(icon, size: context.w(13.5), color: iconColor),
            SizedBox(width: context.w(5)),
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