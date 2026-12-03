import 'package:camera/camera.dart';
import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/scanner_action_cubit.dart';

class ScannedOcrResult {
  final String title;
  final String text;
  final int accuracy;
  final String imagePath;

  const ScannedOcrResult({
    required this.title,
    required this.text,
    required this.accuracy,
    required this.imagePath,
  });
}

class PublicScannerScreen extends StatefulWidget {
  const PublicScannerScreen({super.key});

  @override
  State<PublicScannerScreen> createState() => _PublicScannerScreenState();
}

class _PublicScannerScreenState extends State<PublicScannerScreen> {
  final TextEditingController _resultTextController = TextEditingController();
  bool _isEditingText = false;

  @override
  void dispose() {
    _resultTextController.dispose();
    super.dispose();
  }

  void _saveAndClose(BuildContext context, TextExtractedSuccess state) {
    final finalText = _resultTextController.text.trim();
    if (finalText.isEmpty) return;

    final firstLine = finalText.split('\n').first.trim();
    final generatedTitle = firstLine.length > 28
        ? '${firstLine.substring(0, 28)}...'
        : (firstLine.isEmpty ? 'Scanned Note' : firstLine);

    Navigator.pop(
      context,
      ScannedOcrResult(
        title: generatedTitle,
        text: finalText,
        accuracy: state.accuracy,
        imagePath: state.imagePath,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ScannerActionCubit()..initializeCamera(),
      child: BlocConsumer<ScannerActionCubit, ScannerActionState>(
        listener: (context, state) {
          if (state is TextExtractedSuccess) {
            _resultTextController.text = state.extractedText;
            setState(() => _isEditingText = false);
          }
        },
        builder: (context, state) {
          final bool isFlashOn = state is CameraReady && state.isFlashOn;
          final bool isScanning = state is ScanningImage;

          return Scaffold(
            backgroundColor: const Color(0xFF0A1220),
            extendBody: true,
            resizeToAvoidBottomInset: false,
            body: Stack(
              fit: StackFit.expand,
              children: [
                // 1. بث الكاميرا الحقيقي في الخلفية
                _buildCameraPreview(context, state),

                // 2. الهيدر العلوي (رجوع + شارة الحالة + زر الفلاش)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.w(18),
                        vertical: context.h(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildTopIconButton(
                            context: context,
                            icon: Icons.arrow_back_ios_new_rounded,
                            onTap: () => Navigator.pop(context),
                          ),
                          Flexible(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: context.w(14),
                                vertical: context.h(8),
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E293B)
                                    .withValues(alpha: 0.85),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.white12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.circle,
                                    color: isScanning
                                        ? const Color(0xFFF59E0B)
                                        : const Color(0xFF388BF2),
                                    size: context.w(10),
                                  ),
                                  SizedBox(width: context.w(8)),
                                  Flexible(
                                    child: Text(
                                      isScanning
                                          ? 'Extracting Text...'
                                          : 'Smart OCR',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: context.sp(13),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          _buildTopIconButton(
                            context: context,
                            icon: isFlashOn
                                ? Icons.flash_on_rounded
                                : Icons.flash_off_rounded,
                            iconColor: isFlashOn
                                ? const Color(0xFFFACC15)
                                : Colors.white,
                            onTap: () => context
                                .read<ScannerActionCubit>()
                                .toggleFlash(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 3. إطار التحديد في منتصف الشاشة
                if (state is CameraReady || state is ScanningImage)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: context.h(70)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: context.screenWidth * 0.82,
                            height: context.screenHeight * 0.38,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color(0xFF388BF2),
                                width: 2.5,
                              ),
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          SizedBox(height: context.h(12)),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.w(12),
                              vertical: context.h(6),
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              'Place document inside the frame',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: context.sp(11.5),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),

            // 4. الجزء السفلي (أزرار التحكم أو كارت النتيجة) مثبت دائماً في أسفل الشاشة
            bottomNavigationBar: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(context).bottom,
              ),
              child: state is TextExtractedSuccess
                  ? _buildResultCard(context, state)
                  : _buildBottomCaptureControls(context, state, isScanning),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomCaptureControls(
      BuildContext context,
      ScannerActionState state,
      bool isScanning,
      ) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          context.w(24),
          context.h(8),
          context.w(24),
          context.h(22),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildSideControlButton(
              context: context,
              icon: Icons.photo_library_outlined,
              label: 'Gallery',
              onTap: isScanning
                  ? null
                  : () => context
                  .read<ScannerActionCubit>()
                  .pickFromGalleryAndExtractText(),
            ),
            GestureDetector(
              onTap: () {
                if (state is CameraReady) {
                  context.read<ScannerActionCubit>().captureAndExtractText();
                }
              },
              child: Container(
                width: context.w(74),
                height: context.w(74),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF388BF2).withValues(alpha: 0.4),
                      blurRadius: 20,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Center(
                  child: isScanning
                      ? const CircularProgressIndicator(
                    color: Color(0xFF2B7FFF),
                  )
                      : Container(
                    width: context.w(62),
                    height: context.w(62),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2B7FFF),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2.5,
                      ),
                    ),
                    child: Icon(
                      Icons.qr_code_scanner_rounded,
                      color: Colors.white,
                      size: context.w(27),
                    ),
                  ),
                ),
              ),
            ),
            _buildSideControlButton(
              context: context,
              icon: Icons.refresh_rounded,
              label: 'Reset',
              onTap: isScanning
                  ? null
                  : () =>
                  context.read<ScannerActionCubit>().initializeCamera(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraPreview(BuildContext context, ScannerActionState state) {
    CameraController? controller;
    if (state is CameraReady) controller = state.controller;
    if (state is ScanningImage) controller = state.controller;
    if (state is TextExtractedSuccess) controller = state.controller;

    if (controller != null && controller.value.isInitialized) {
      final previewSize = controller.value.previewSize;
      if (previewSize != null) {
        return SizedBox.expand(
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: previewSize.height,
              height: previewSize.width,
              child: CameraPreview(controller),
            ),
          ),
        );
      }
      return CameraPreview(controller);
    }

    if (state is ScannerError) {
      return Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: context.w(28),
            vertical: context.h(90),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline_rounded,
                color: Colors.redAccent,
                size: context.w(42),
              ),
              SizedBox(height: context.h(12)),
              Text(
                state.message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: context.sp(14),
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return const Center(
      child: CircularProgressIndicator(color: Color(0xFF388BF2)),
    );
  }

  Widget _buildTopIconButton({
    required BuildContext context,
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: context.w(42),
        height: context.w(42),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B).withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white12),
        ),
        child: Icon(icon, color: iconColor, size: context.w(19)),
      ),
    );
  }

  Widget _buildSideControlButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: context.w(64),
        padding: EdgeInsets.symmetric(vertical: context.h(9)),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B).withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: context.w(21)),
            SizedBox(height: context.h(3)),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: context.sp(10.5),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(BuildContext context, TextExtractedSuccess state) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        context.w(20),
        context.h(12),
        context.w(20),
        context.h(20),
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 25,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4.5,
                decoration: BoxDecoration(
                  color: const Color(0xFFCBD5E1),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            SizedBox(height: context.h(14)),
            Row(
              children: [
                Icon(
                  Icons.auto_awesome,
                  color: const Color(0xFF2B7FFF),
                  size: context.w(16),
                ),
                SizedBox(width: context.w(6)),
                Expanded(
                  child: Text(
                    'AI EXTRACTED',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFF2B7FFF),
                      fontSize: context.sp(11.5),
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                if (state.hasValidText) ...[
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.w(8),
                      vertical: context.h(3),
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${state.accuracy}% accurate',
                      style: TextStyle(
                        color: const Color(0xFF15803D),
                        fontSize: context.sp(10.5),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(width: context.w(8)),
                ],
                InkWell(
                  onTap: () =>
                      context.read<ScannerActionCubit>().resumeScanning(),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.w(6),
                      vertical: context.h(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.refresh_rounded,
                          size: context.w(15),
                          color: const Color(0xFF475569),
                        ),
                        SizedBox(width: context.w(3)),
                        Text(
                          'Retake',
                          style: TextStyle(
                            fontSize: context.sp(11.5),
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF475569),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.h(8)),
            Text(
              'Scanned Text',
              style: TextStyle(
                fontSize: context.sp(19),
                fontWeight: FontWeight.w800,
                color: const Color(0xFF0A1220),
              ),
            ),
            SizedBox(height: context.h(8)),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(context.w(12)),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: _isEditingText
                      ? const Color(0xFF2B7FFF)
                      : const Color(0xFFE2E8F0),
                ),
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: context.h(52),
                  maxHeight: context.h(135),
                ),
                child: _isEditingText
                    ? TextField(
                  controller: _resultTextController,
                  maxLines: null,
                  autofocus: true,
                  onChanged: (val) => context
                      .read<ScannerActionCubit>()
                      .updateExtractedText(val),
                  style: TextStyle(
                    fontSize: context.sp(14),
                    color: const Color(0xFF0F172A),
                    height: 1.45,
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                )
                    : SingleChildScrollView(
                  child: SelectableText(
                    _resultTextController.text,
                    style: TextStyle(
                      fontSize: context.sp(14),
                      color: const Color(0xFF334155),
                      height: 1.45,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: context.h(16)),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildActionChip(
                    context: context,
                    icon: _isEditingText
                        ? Icons.check_rounded
                        : Icons.edit_outlined,
                    label: _isEditingText ? 'Done' : 'Edit text',
                    isPrimary: _isEditingText,
                    onTap: () =>
                        setState(() => _isEditingText = !_isEditingText),
                  ),
                  SizedBox(width: context.w(8)),
                  _buildActionChip(
                    context: context,
                    icon: Icons.copy_rounded,
                    label: 'Copy',
                    onTap: () {
                      Clipboard.setData(
                        ClipboardData(text: _resultTextController.text),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Text copied to clipboard!'),
                          behavior: SnackBarBehavior.floating,
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                  if (state.hasValidText) ...[
                    SizedBox(width: context.w(8)),
                    _buildActionChip(
                      context: context,
                      icon: Icons.bookmark_add_outlined,
                      label: 'Save Note',
                      isPrimary: true,
                      onTap: () => _saveAndClose(context, state),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionChip({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isPrimary = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.w(13),
          vertical: context.h(10),
        ),
        decoration: BoxDecoration(
          color: isPrimary ? const Color(0xFF165DFF) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color:
            isPrimary ? const Color(0xFF165DFF) : const Color(0xFFE2E8F0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isPrimary ? Colors.white : const Color(0xFF475569),
              size: context.w(17),
            ),
            SizedBox(width: context.w(6)),
            Text(
              label,
              style: TextStyle(
                color: isPrimary ? Colors.white : const Color(0xFF334155),
                fontSize: context.sp(13),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}