import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../ai_chat/presentation/screens/ai_chat_view.dart';
import '../../../saved_library/presentation/screens/saved_library_view.dart';
import '../../../voice_recording/presentation/screens/recording_dashboard_view.dart';
import '../../domain/entities/scanned_document_entity.dart';
import '../widget/main_dashboard/ai_chat_promo_banner.dart';
import '../widget/main_dashboard/dashboard_bottom_nav_bar.dart';
import '../widget/main_dashboard/dashboard_header.dart';
import '../widget/main_dashboard/dashboard_hero_banner.dart';
import '../widget/main_dashboard/quick_tools_section.dart';
import '../widget/main_dashboard/recent_document_card.dart';
import 'public_scanner_screen.dart';

class MainDashboardScreen extends StatefulWidget {
  const MainDashboardScreen({super.key});

  @override
  State<MainDashboardScreen> createState() => _MainDashboardScreenState();
}

class _MainDashboardScreenState extends State<MainDashboardScreen> {
  int _currentTabIndex = 0;
  late List<ScannedDocumentEntity> _recentDocs;

  @override
  void initState() {
    super.initState();
    _recentDocs = List<ScannedDocumentEntity>.from(
      ScannedDocumentEntity.sampleDocuments,
    );
  }

  String _formatCurrentDate() {
    final now = DateTime.now();
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final int hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final String minute = now.minute.toString().padLeft(2, '0');
    final String period = now.hour >= 12 ? 'PM' : 'AM';
    return 'Today, $hour:$minute $period · ${months[now.month - 1]} ${now.day}';
  }

  Future<void> _openCameraScanner() async {
    final ScannedOcrResult? result = await Navigator.push<ScannedOcrResult>(
      context,
      MaterialPageRoute(builder: (_) => const PublicScannerScreen()),
    );

    if (result != null && mounted) {
      setState(() {
        _recentDocs.insert(
          0,
          ScannedDocumentEntity(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: result.title,
            previewText: result.text,
            formattedDate: _formatCurrentDate(),
            accuracy: result.accuracy,
          ),
        );
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Saved "${result.title}" (${result.accuracy}% accurate)'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _openDocumentEditorSheet(ScannedDocumentEntity doc) {
    final controller = TextEditingController(text: doc.previewText);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                context.w(20),
                context.h(14),
                context.w(20),
                context.h(22),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFCBD5E1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  SizedBox(height: context.h(16)),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          doc.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: context.sp(17.5),
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF0F172A),
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.w(8),
                          vertical: context.h(4),
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${doc.accuracy}% accurate',
                          style: TextStyle(
                            color: const Color(0xFF15803D),
                            fontSize: context.sp(10.5),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.h(12)),
                  Container(
                    padding: EdgeInsets.all(context.w(12)),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: TextField(
                      controller: controller,
                      maxLines: 6,
                      style: TextStyle(
                        fontSize: context.sp(13.5),
                        color: const Color(0xFF1E293B),
                        height: 1.45,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  SizedBox(height: context.h(16)),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Clipboard.setData(
                              ClipboardData(text: controller.text),
                            );
                            Navigator.pop(sheetContext);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Copied to clipboard!'),
                                behavior: SnackBarBehavior.floating,
                                duration: Duration(seconds: 1),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              vertical: context.h(13),
                            ),
                            side: const BorderSide(color: Color(0xFF165DFF)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: Icon(
                            Icons.copy_rounded,
                            size: context.w(17),
                            color: const Color(0xFF165DFF),
                          ),
                          label: Text(
                            'Copy Text',
                            style: TextStyle(
                              color: const Color(0xFF165DFF),
                              fontSize: context.sp(13),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: context.w(10)),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(sheetContext);
                            setState(() => _currentTabIndex = 2);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF165DFF),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                              vertical: context.h(13),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Text(
                            'Ask AI About It',
                            style: TextStyle(
                              fontSize: context.sp(13),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showComingSoonToast(String featureName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$featureName — جاهز لربط الـ Logic في الخطوة الجاية!'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FF),
      body: IndexedStack(
        index: _currentTabIndex,
        children: [
          // Tab 0: الشاشة الرئيسية (Home)
          _buildHomeTab(_recentDocs),

          // Tab 1: شاشة التسجيل الصوتي (Record)
          RecordingDashboardView(
            onNavigateToAiChat: () => setState(() => _currentTabIndex = 2),
          ),

          // Tab 2: شاشة الشات الذكي (AI Chat)
          const AiChatView(),

          // Tab 3: شاشة المكتبة المحفوظة (Saved)
          const SavedLibraryView(),
        ],
      ),

      // شريط التنقل السفلي المشترك لكل التابات
      bottomNavigationBar: DashboardBottomNavBar(
        currentIndex: _currentTabIndex,
        onTabSelected: (index) => setState(() => _currentTabIndex = index),
        onCenterScanTap: _openCameraScanner,
      ),
    );
  }

  Widget _buildHomeTab(List<ScannedDocumentEntity> recentDocs) {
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
            // 1. الهيدر العلوي
            DashboardHeader(
              onProfileTap: () =>
                  _showComingSoonToast('Profile & Google Account'),
            ),
            SizedBox(height: context.h(18)),

            // 2. البانر الترحيبي (Start Scanning)
            DashboardHeroBanner(
              onStartScanningTap: _openCameraScanner,
            ),
            SizedBox(height: context.h(22)),

            // 3. الأدوات السريعة
            QuickToolsSection(
              onExploreAllTap: () => _showComingSoonToast('All Tools'),
              onScanDocTap: _openCameraScanner,
              onAddRecordingTap: () => setState(() => _currentTabIndex = 1),
              onAiChatTap: () => setState(() => _currentTabIndex = 2),
              onExportPdfTap: () => _showComingSoonToast('Export to PDF'),
            ),
            SizedBox(height: context.h(22)),

            // 4. عنوان قائمة Recent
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
                    'Recent',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(16.5),
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => setState(() => _currentTabIndex = 3),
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
                          'View All',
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

            // 5. كروت المستندات الأخيرة
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: recentDocs.length,
              separatorBuilder: (_, __) => SizedBox(height: context.h(12)),
              itemBuilder: (context, index) {
                final doc = recentDocs[index];
                return RecentDocumentCard(
                  document: doc,
                  onEditTap: () => _openDocumentEditorSheet(doc),
                  onSummarizeTap: () => setState(() => _currentTabIndex = 2),
                  onExportPdfTap: () =>
                      _showComingSoonToast('Export PDF: ${doc.title}'),
                  onMoreTap: () => _openDocumentEditorSheet(doc),
                );
              },
            ),
            SizedBox(height: context.h(18)),

            // 6. بانر المساعد الذكي السفلي
            AiChatPromoBanner(
              onTryAiChatTap: () => setState(() => _currentTabIndex = 2),
            ),
          ],
        ),
      ),
    );
  }
}