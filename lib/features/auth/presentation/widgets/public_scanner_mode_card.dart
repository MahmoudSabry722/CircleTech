import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class PublicScannerModeCard extends StatefulWidget {
  final VoidCallback onTap;

  const PublicScannerModeCard({
    super.key,
    required this.onTap,
  });

  @override
  State<PublicScannerModeCard> createState() => _PublicScannerModeCardState();
}

class _PublicScannerModeCardState extends State<PublicScannerModeCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _isPressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOutCubic,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0A1220).withValues(alpha: 0.04),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(
              color: _isPressed
                  ? const Color(0xFF388BF2)
                  : const Color(0xFFE2E8F0),
              width: 1.2,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onTap,
            onHighlightChanged: (value) {
              setState(() => _isPressed = value);
            },
            splashColor: const Color(0xFF388BF2).withValues(alpha: 0.12),
            highlightColor: const Color(0xFF388BF2).withValues(alpha: 0.05),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.w(16),
                vertical: context.h(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: context.w(50),
                    height: context.w(50),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEBF4FF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      Icons.qr_code_scanner_rounded,
                      color: const Color(0xFF2B7FFF),
                      size: context.w(23),
                    ),
                  ),
                  SizedBox(width: context.w(14)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Public scanner mode',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: context.sp(15.5),
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF0A1220),
                          ),
                        ),
                        SizedBox(height: context.h(4)),
                        Text(
                          'Scan, extract and save any page',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: context.sp(12.5),
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: context.w(8)),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: context.w(36),
                    height: context.w(36),
                    decoration: BoxDecoration(
                      color: _isPressed
                          ? const Color(0xFF2B7FFF)
                          : const Color(0xFFF8FAFC),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: _isPressed ? Colors.white : const Color(0xFF2B7FFF),
                      size: context.w(18),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}