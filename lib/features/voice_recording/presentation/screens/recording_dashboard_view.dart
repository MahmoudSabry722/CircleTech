import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/voice_recording_entity.dart';
import '../widgets/active_recorder_card.dart';
import '../widgets/recent_recording_card.dart';
import '../widgets/recording_header.dart';
import '../widgets/recording_hero_banner.dart';
import '../widgets/recording_tip_banner.dart';

class RecordingDashboardView extends StatefulWidget {
  final VoidCallback onNavigateToAiChat;

  const RecordingDashboardView({
    super.key,
    required this.onNavigateToAiChat,
  });

  @override
  State<RecordingDashboardView> createState() => _RecordingDashboardViewState();
}

class _RecordingDashboardViewState extends State<RecordingDashboardView> {
  // حالة UI مبدئية للتجربة قبل ربط RecordingCubit
  bool _isRecording = true;

  void _showComingSoonToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$message — جاهز لربط الـ Logic!',
          style: TextStyle(fontSize: context.sp(13)),
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final recordings = VoiceRecordingEntity.sampleRecordings;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          context.w(16),
          context.h(14),
          context.w(16),
          context.h(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. الهيدر
            RecordingHeader(
              onSettingsTap: () => _showComingSoonToast('Audio Settings'),
            ),
            SizedBox(height: context.h(16)),

            // 2. البانر العلوي
            const RecordingHeroBanner(),
            SizedBox(height: context.h(16)),

            // 3. كارت التسجيل النشط
            ActiveRecorderCard(
              isRecording: _isRecording,
              formattedDuration: '00:00:25',
              onToggleRecordTap: () {
                setState(() => _isRecording = !_isRecording);
              },
              onStopTap: () {
                setState(() => _isRecording = false);
                _showComingSoonToast('Stop & Save Recording');
              },
            ),
            SizedBox(height: context.h(22)),

            // 4. عنوان قائمة Recent Recordings
            Row(
              children: [
                Icon(
                  Icons.history_rounded,
                  color: const Color(0xFF165DFF),
                  size: context.w(20),
                ),
                SizedBox(width: context.w(6)),
                Expanded(
                  child: Text(
                    'Recent Recordings',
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
                  onTap: () => _showComingSoonToast('All Recordings'),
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
                          'See All',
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

            // 5. قائمة التسجيلات الأخيرة
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: recordings.length,
              separatorBuilder: (_, __) => SizedBox(height: context.h(12)),
              itemBuilder: (context, index) {
                final rec = recordings[index];
                return RecentRecordingCard(
                  recording: rec,
                  onViewTextTap: () =>
                      _showComingSoonToast('View Text: ${rec.title}'),
                  onSummarizeTap: () =>
                      _showComingSoonToast('Summarize: ${rec.title}'),
                  onExportPdfTap: () =>
                      _showComingSoonToast('Export PDF: ${rec.title}'),
                  onShareTap: () =>
                      _showComingSoonToast('Share: ${rec.title}'),
                  onMoreTap: () => _showComingSoonToast('More Options'),
                );
              },
            ),
            SizedBox(height: context.h(18)),

            // 6. بانر النصيحة السفلي
            RecordingTipBanner(
              onTryAiChatTap: widget.onNavigateToAiChat,
            ),
          ],
        ),
      ),
    );
  }
}