import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final double? height;
  final double? width;
  final double borderRadius;
  final double? fontSize;
  final FontWeight fontWeight;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  final double? iconSize;
  final bool isLoading;
  final BorderSide? borderSide;
  final EdgeInsetsGeometry? padding;

  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = Colors.white,
    this.foregroundColor = const Color(0xFF060D1A),
    this.height,
    this.width = double.infinity,
    this.borderRadius = 18.0,
    this.fontSize,
    this.fontWeight = FontWeight.w700,
    this.suffixIcon,
    this.prefixIcon,
    this.iconSize,
    this.isLoading = false,
    this.borderSide,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final double resolvedHeight = height ?? context.h(56).clamp(48.0, 62.0);
    final double resolvedFontSize = fontSize ?? context.sp(15.5);
    final double resolvedIconSize = iconSize ?? context.w(19).clamp(17.0, 23.0);
    final double loaderSize = context.w(22).clamp(18.0, 26.0);

    return SizedBox(
      width: width,
      height: resolvedHeight,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: backgroundColor.withValues(alpha: 0.6),
          elevation: 0,
          padding: padding ??
              EdgeInsets.symmetric(horizontal: context.w(16)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: borderSide ?? BorderSide.none,
          ),
        ),
        child: isLoading
            ? SizedBox(
          height: loaderSize,
          width: loaderSize,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
          ),
        )
            : FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (prefixIcon != null) ...[
                Icon(
                  prefixIcon,
                  size: resolvedIconSize,
                  color: foregroundColor,
                ),
                SizedBox(width: context.w(8)),
              ],
              Text(
                text,
                maxLines: 1,
                style: TextStyle(
                  fontSize: resolvedFontSize,
                  fontWeight: fontWeight,
                  color: foregroundColor,
                ),
              ),
              if (suffixIcon != null) ...[
                SizedBox(width: context.w(8)),
                Icon(
                  suffixIcon,
                  size: resolvedIconSize,
                  color: foregroundColor,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}