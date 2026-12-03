import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../auth/presentation/cubit/public_scanner_cubit.dart';
import 'public_scanner_screen.dart';

class PublicScannerDashboard extends StatelessWidget {
  const PublicScannerDashboard({super.key});

  int _getRemainingTries(PublicScannerState state) {
    if (state is PublicScannerInitial) return state.remainingTries;
    if (state is PublicScannerTryConsumed) return state.remainingTries;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: context.w(18),
            vertical: context.h(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. الهيدر (اللوجو وزرار تسجيل الدخول)
              _buildHeader(context),
              SizedBox(height: context.h(22)),

              // 2. كارت الـ Hero الرئيسي
              _buildHeroCard(context),
              SizedBox(height: context.h(22)),

              // 3. أزرار الإجراءات السريعة
              _buildActionButtons(context),
              SizedBox(height: context.h(28)),

              // 4. قسم المميزات المقفولة
              _buildLockedFeaturesSection(context),
              SizedBox(height: context.h(28)),

              // 5. بانر التسجيل السفلي
              _buildBottomPromoBanner(context),
              SizedBox(height: context.h(16)),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // 1. الهيدر العلوي
  // ==========================================
  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: context.w(42),
          height: context.w(42),
          decoration: BoxDecoration(
            color: const Color(0xFF1E50FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.document_scanner_rounded,
            color: Colors.white,
            size: context.w(22),
          ),
        ),
        SizedBox(width: context.w(10)),
        Expanded(
          child: Text(
            'Smart OCR',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: context.sp(18),
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0F172A),
            ),
          ),
        ),
        SizedBox(width: context.w(8)),
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            backgroundColor: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: context.w(14),
              vertical: context.h(8),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
          ),
          child: Text(
            'Sign In / Sign Up',
            style: TextStyle(
              color: const Color(0xFF1E50FF),
              fontSize: context.sp(12),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // 2. الكارت الترحيبي (Hero Card)
  // ==========================================
  Widget _buildHeroCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.w(20)),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE3F0FF), Color(0xFFD4E6FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E50FF).withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Turn Any Document\ninto Editable Text',
                  style: TextStyle(
                    fontSize: context.sp(19),
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                    height: 1.3,
                  ),
                ),
                SizedBox(height: context.h(4)),
                Text(
                  'Instantly',
                  style: TextStyle(
                    fontSize: context.sp(23),
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFF1E50FF),
                  ),
                ),
                SizedBox(height: context.h(18)),
                Text(
                  'Scan • Extract • Edit • Share',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: context.sp(11.5),
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF64748B).withOpacity(0.85),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: context.w(8)),
          Stack(
            alignment: Alignment.topRight,
            children: [
              Icon(
                Icons.description_rounded,
                size: context.w(82),
                color: Colors.white.withOpacity(0.9),
              ),
              Container(
                padding: EdgeInsets.all(context.w(6)),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  'OCR',
                  style: TextStyle(
                    color: const Color(0xFF1E50FF),
                    fontSize: context.sp(10),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 3. أزرار الأكشن (Quick Scan & Sample Image)
  // ==========================================
  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        BlocConsumer<PublicScannerCubit, PublicScannerState>(
          listener: (context, state) {
            if (state is PublicScannerLimitExceeded) {
              _showLimitExceededDialog(context);
            } else if (state is PublicScannerTryConsumed) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PublicScannerScreen()),
              );
            }
          },
          builder: (context, state) {
            final remaining = _getRemainingTries(state);
            return InkWell(
              onTap: () {
                context.read<PublicScannerCubit>().consumeTryAndScan();
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  vertical: context.h(16),
                  horizontal: context.w(18),
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2B7FFF), Color(0xFF1E50FF)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1E50FF).withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                      size: context.w(22),
                    ),
                    SizedBox(width: context.w(10)),
                    Expanded(
                      child: Text(
                        'Try Quick Scan',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: context.sp(15.5),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(width: context.w(8)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.w(10),
                        vertical: context.h(4),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$remaining/3 left',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: context.sp(11.5),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(width: context.w(8)),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                      size: context.w(15),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        SizedBox(height: context.h(12)),
        InkWell(
          onTap: () => _showSampleImageDemoSheet(context),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: context.h(17),
              horizontal: context.w(18),
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.image_outlined,
                  color: const Color(0xFF0F172A),
                  size: context.w(22),
                ),
                SizedBox(width: context.w(10)),
                Expanded(
                  child: Text(
                    'Try with Sample Image',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFF0F172A),
                      fontSize: context.sp(15),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(width: context.w(8)),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: const Color(0xFF0F172A),
                  size: context.w(15),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // 4. قسم المميزات المقفولة (Locked Features)
  // ==========================================
  Widget _buildLockedFeaturesSection(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            'Unlock More Powerful Features',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: context.sp(16),
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0F172A),
            ),
          ),
        ),
        SizedBox(height: context.h(16)),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _buildLockedFeatureCard(
                  context: context,
                  icon: Icons.auto_fix_high_rounded,
                  title: 'AI Auto-Correct\n& Formatting',
                  featureName: 'AI Auto-Correct & Formatting',
                  description:
                  'Automatically fix spelling errors, organize messy lecture notes into clean bullet points, and structure headings with AI.',
                ),
              ),
              SizedBox(width: context.w(8)),
              Expanded(
                child: _buildLockedFeatureCard(
                  context: context,
                  icon: Icons.translate_rounded,
                  title: 'Instant Multi-Language\nTranslation',
                  featureName: 'Instant Multi-Language Translation',
                  description:
                  'Translate scanned pages between English, Arabic, and 50+ languages in one tap — even offline.',
                ),
              ),
              SizedBox(width: context.w(8)),
              Expanded(
                child: _buildLockedFeatureCard(
                  context: context,
                  icon: Icons.cloud_upload_outlined,
                  title: 'Save & Sync\nScan History',
                  featureName: 'Save & Sync Scan History',
                  description:
                  'Keep all your scanned lectures organized locally and automatically backed up to your Google Drive.',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLockedFeatureCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String featureName,
    required String description,
  }) {
    return InkWell(
      onTap: () => _showLockedFeatureUpsellSheet(
        context: context,
        icon: icon,
        title: featureName,
        description: description,
      ),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(8),
          vertical: context.h(12),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF1F5F9)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0F172A).withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: context.w(44),
                  height: context.w(44),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBF4FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: const Color(0xFF1E50FF),
                    size: context.w(22),
                  ),
                ),
                Positioned(
                  right: -5,
                  top: -5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.lock_outline_rounded,
                      color: const Color(0xFF0F172A),
                      size: context.w(12),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.h(10)),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: context.sp(10),
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0F172A),
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // 5. بانر الدخول السفلي (Bottom Promo Banner)
  // ==========================================
  Widget _buildBottomPromoBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.w(14)),
      decoration: BoxDecoration(
        color: const Color(0xFFEBF4FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: context.w(42),
            height: context.w(42),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.card_giftcard_rounded,
              color: const Color(0xFF1E50FF),
              size: context.w(22),
            ),
          ),
          SizedBox(width: context.w(10)),
          Expanded(
            child: Text(
              'Want to save your scans\nand access full AI tools?',
              style: TextStyle(
                fontSize: context.sp(12),
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0F172A),
              ),
            ),
          ),
          SizedBox(width: context.w(8)),
          CustomElevatedButton(
            text: 'Create Free Account',
            width: null,
            height: context.h(40),
            borderRadius: 12,
            fontSize: context.sp(11),
            fontWeight: FontWeight.w700,
            backgroundColor: const Color(0xFF1E50FF),
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: context.w(12),
              vertical: context.h(10),
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // النوافذ التفاعلية (Dialogs & Bottom Sheets)
  // ==========================================

  void _showLimitExceededDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: Row(
          children: [
            const Icon(Icons.lock_clock_rounded, color: Color(0xFF1E50FF)),
            SizedBox(width: context.w(8)),
            Expanded(
              child: Text(
                'Free Scans Completed',
                style: TextStyle(
                  fontSize: context.sp(17),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          'You have used all 3 free guest scans. Sign in with your Google account to unlock unlimited scans, AI auto-correction, and Google Drive sync.',
          style: TextStyle(
            color: const Color(0xFF475569),
            fontSize: context.sp(13.5),
            height: 1.45,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Later', style: TextStyle(color: Color(0xFF64748B))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E50FF),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context);
            },
            child: const Text('Sign in with Google'),
          ),
        ],
      ),
    );
  }

  void _showLockedFeatureUpsellSheet({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              context.w(24),
              context.h(14),
              context.w(24),
              context.h(28),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: context.h(24)),
                Container(
                  width: context.w(64),
                  height: context.w(64),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBF4FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    icon,
                    color: const Color(0xFF1E50FF),
                    size: context.w(32),
                  ),
                ),
                SizedBox(height: context.h(16)),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: context.sp(19),
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                SizedBox(height: context.h(10)),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: context.sp(13.5),
                    color: const Color(0xFF64748B),
                    height: 1.5,
                  ),
                ),
                SizedBox(height: context.h(24)),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E50FF),
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: context.h(15)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(sheetContext);
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Continue with Google to Unlock',
                      style: TextStyle(
                        fontSize: context.sp(15),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSampleImageDemoSheet(BuildContext context) {
    const sampleExtractedText =
        'Design Thinking\nEmpathy helps us understand real user needs, not assumed ones. Observe, define, ideate and prototype.';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              context.w(24),
              context.h(14),
              context.w(24),
              context.h(28),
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
                SizedBox(height: context.h(18)),
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Icon(
                            Icons.auto_awesome,
                            color: const Color(0xFF1E50FF),
                            size: context.w(18),
                          ),
                          SizedBox(width: context.w(6)),
                          Flexible(
                            child: Text(
                              'SAMPLE OCR RESULT',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: const Color(0xFF1E50FF),
                                fontSize: context.sp(12),
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: context.w(8)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.w(10),
                        vertical: context.h(4),
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '98% accurate',
                        style: TextStyle(
                          color: const Color(0xFF15803D),
                          fontSize: context.sp(11),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.h(16)),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(context.w(14)),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFBEB),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFFDE68A)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Original Sample Note:',
                        style: TextStyle(
                          fontSize: context.sp(11),
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF92400E),
                        ),
                      ),
                      SizedBox(height: context.h(4)),
                      Text(
                        '“Design Thinking — Empathy helps us understand real user needs, not assumed ones. Observe -> define -> ideate -> prototype”',
                        style: TextStyle(
                          fontSize: context.sp(12.5),
                          fontStyle: FontStyle.italic,
                          color: const Color(0xFF78350F),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.h(16)),
                Text(
                  'Extracted Editable Text:',
                  style: TextStyle(
                    fontSize: context.sp(13),
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                SizedBox(height: context.h(8)),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(context.w(14)),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: SelectableText(
                    sampleExtractedText,
                    style: TextStyle(
                      fontSize: context.sp(14),
                      color: const Color(0xFF334155),
                      height: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: context.h(20)),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: context.h(14)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          side: const BorderSide(color: Color(0xFF1E50FF)),
                        ),
                        onPressed: () {
                          Clipboard.setData(
                            const ClipboardData(text: sampleExtractedText),
                          );
                          Navigator.pop(sheetContext);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Sample text copied to clipboard!'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        icon: Icon(
                          Icons.copy_rounded,
                          size: context.w(18),
                          color: const Color(0xFF1E50FF),
                        ),
                        label: Text(
                          'Copy Text',
                          style: TextStyle(
                            color: const Color(0xFF1E50FF),
                            fontSize: context.sp(13),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: context.w(12)),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E50FF),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: context.h(14)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(sheetContext);
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Unlock AI Tools',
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
        );
      },
    );
  }
}