import 'package:flutter/material.dart';

import 'package:app_starterkit/configs/theme/app_colors.dart';

/// ============================================================================
/// AppOutlinedButton — Tombol sekunder (outline) yang konsisten.
///
/// Memiliki fitur yang sama dengan AppFilledButton namun dengan gaya outline.
/// ============================================================================
class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key,
    this.onPressed,
    this.text,
    this.radius = 8,
    this.fontSize = 12,
    this.leading,
    this.suffixIcon,
    this.borderColor = AppColors.primary,
    this.isLoading = false,
    this.padding,
    this.fontColor,
    this.fontWeight,
  });

  final VoidCallback? onPressed;
  final String? text;
  final double radius;
  final double fontSize;
  final Widget? leading;
  final Widget? suffixIcon;
  final Color borderColor;
  final bool isLoading;
  final EdgeInsetsGeometry? padding;
  final Color? fontColor;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        elevation: 0,
        side: BorderSide(color: borderColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: isLoading ? () {} : onPressed,
      child: Padding(
        padding:
            padding ?? const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        child: isLoading
            ? SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(color: borderColor),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (leading != null) ...[leading!],
                  if (leading != null && text != null) ...[
                    const SizedBox(width: 8),
                  ],
                  if (text != null) ...[
                    Text(
                      text!,
                      style: TextStyle(
                        fontSize: fontSize,
                        color: fontColor ?? borderColor,
                        fontWeight: fontWeight ?? FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  if (suffixIcon != null) ...[
                    const SizedBox(width: 8),
                    suffixIcon!,
                  ],
                ],
              ),
      ),
    );
  }
}
