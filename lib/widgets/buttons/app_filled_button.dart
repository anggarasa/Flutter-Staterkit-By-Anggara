import 'package:flutter/material.dart';

import 'package:app_starterkit/configs/theme/app_colors.dart';

/// ============================================================================
/// AppFilledButton — Tombol utama (filled/solid) yang konsisten.
///
/// Fitur:
/// - Loading state dengan CircularProgressIndicator
/// - Leading icon dan suffix icon opsional
/// - Customizable warna, radius, ukuran font
///
/// PENGGUNAAN:
/// ```dart
/// AppFilledButton(
///   text: "Simpan",
///   onPressed: () => doSomething(),
///   isLoading: isSubmitting,
/// )
/// ```
/// ============================================================================
class AppFilledButton extends StatelessWidget {
  const AppFilledButton({
    super.key,
    this.onPressed,
    this.text,
    this.radius = 8,
    this.fontSize = 12,
    this.leading,
    this.suffixIcon,
    this.backgroundColor = AppColors.primary,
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
  final Color backgroundColor;
  final bool isLoading;
  final EdgeInsetsGeometry? padding;
  final Color? fontColor;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        elevation: 0,
        backgroundColor: backgroundColor,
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
            ? const SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(color: AppColors.white),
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
                        color: fontColor,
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
