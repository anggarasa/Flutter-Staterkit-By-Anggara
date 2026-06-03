import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// ============================================================================
/// LabeledTextField — Custom text field dengan label dan error handling.
///
/// Fitur:
/// - Border state: enabled, focused, disabled, error
/// - Prefix & suffix icon
/// - Character counter opsional
/// - Auto-unfocus saat tap di luar
///
/// PENGGUNAAN:
/// ```dart
/// LabeledTextField(
///   controller: myController,
///   hintText: "Masukkan nama...",
///   color: Colors.black,
///   errorText: _nameError,
///   onChanged: (value) => setState(() => _nameError = null),
/// )
/// ```
/// ============================================================================
class LabeledTextField extends StatelessWidget {
  const LabeledTextField({
    super.key,
    this.color = Colors.white,
    this.errorColor = Colors.red,
    this.disabledColor = Colors.transparent,
    this.labelText,
    this.hintText,
    this.errorText,
    this.radius = 6,
    this.controller,
    this.suffixIcon,
    this.obscureText = false,
    this.contentPadding = const EdgeInsets.fromLTRB(16, 18, 16, 18),
    this.hintStyle,
    this.maxLength,
    this.onChanged,
    this.fontSize,
    this.textAlign = TextAlign.start,
    this.inputFormatters,
    this.keyboardType,
    this.prefixIcon,
    this.prefixIconConstraints,
    this.enabledColor,
    this.enabled,
    this.maxLines = 1,
    this.minLines,
    this.cursorColor,
    this.suffix,
    this.onSubmitted,
    this.onTap,
    this.readOnly = false,
    this.fillColor,
    this.style,
    this.floatingLabelBehavior,
    this.focusNode,
    this.textInputAction,
    this.helperText,
    this.helperStyle,
    this.textColor,
    this.isCollapsed,
    this.isBorderTransparent = false,
    this.onTapOutside,
    this.showCounter = false,
  });

  final Color color;
  final Color errorColor;
  final Color? enabledColor;
  final Color? cursorColor;
  final String? labelText;
  final String? hintText;
  final String? errorText;
  final double radius;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final BoxConstraints? prefixIconConstraints;
  final Widget? suffix;
  final bool obscureText;
  final EdgeInsetsGeometry contentPadding;
  final TextStyle? hintStyle;
  final double? fontSize;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final Function(String value)? onChanged;
  final Function(String value)? onSubmitted;
  final TextAlign textAlign;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final bool? enabled;
  final void Function()? onTap;
  final bool readOnly;
  final Color? fillColor;
  final TextStyle? style;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final Color disabledColor;
  final String? helperText;
  final TextStyle? helperStyle;
  final Color? textColor;
  final bool? isCollapsed;
  final bool isBorderTransparent;
  final void Function(PointerDownEvent event)? onTapOutside;
  final bool showCounter;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: enabledColor != null
                ? enabledColor!
                : controller != null && controller!.text.isNotEmpty
                    ? color
                    : Colors.black.withValues(alpha: 0.8),
          ),
          borderRadius: BorderRadius.circular(radius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: color),
          borderRadius: BorderRadius.circular(radius),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: disabledColor),
          borderRadius: BorderRadius.circular(radius),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: isBorderTransparent ? Colors.transparent : errorColor,
          ),
          borderRadius: BorderRadius.circular(radius),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: isBorderTransparent ? Colors.transparent : errorColor,
          ),
          borderRadius: BorderRadius.circular(radius),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: color),
          borderRadius: BorderRadius.circular(radius),
        ),
        fillColor: fillColor,
        filled: fillColor != null,
        labelText: labelText,
        labelStyle: TextStyle(
          color: enabled == false
              ? disabledColor
              : errorText != null
                  ? errorColor
                  : color,
          fontSize: fontSize ?? 14,
          fontWeight: FontWeight.w500,
        ),
        floatingLabelStyle: TextStyle(
          color: enabled == false
              ? disabledColor
              : errorText != null
                  ? errorColor
                  : color,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        floatingLabelBehavior: floatingLabelBehavior,
        hintText: hintText,
        hintStyle: hintStyle ??
            TextStyle(
              fontSize: 11,
              fontStyle: FontStyle.italic,
              color: Colors.black.withValues(alpha: 0.4),
            ),
        helperText: helperText,
        helperStyle: helperStyle ?? const TextStyle(fontSize: 10),
        errorText: errorText,
        errorStyle: TextStyle(fontSize: 10, color: errorColor),
        errorMaxLines: 2,
        contentPadding: contentPadding,
        suffixIcon: suffixIcon,
        suffixIconColor: errorText != null ? errorColor : color,
        suffix: suffix,
        prefixIcon: prefixIcon,
        prefixIconConstraints: prefixIconConstraints,
        counter: showCounter ? null : const SizedBox(),
        isCollapsed: isCollapsed,
      ),
      cursorColor: cursorColor ?? color,
      cursorErrorColor: errorColor,
      obscureText: obscureText,
      obscuringCharacter: "*",
      maxLength: maxLength,
      onChanged: onChanged,
      onTapOutside: onTapOutside ??
          (event) => FocusManager.instance.primaryFocus?.unfocus(),
      onSubmitted: onSubmitted,
      onTap: onTap,
      readOnly: readOnly,
      style: style ??
          TextStyle(
            fontSize: fontSize ?? 14,
            fontWeight: enabled == false ? FontWeight.w600 : FontWeight.w500,
            color: errorText != null
                ? errorColor
                : enabled == false
                    ? disabledColor
                    : textColor ?? color,
          ),
      textAlign: textAlign,
      inputFormatters: inputFormatters,
      keyboardType: keyboardType,
      enabled: enabled,
      textInputAction: textInputAction,
      maxLines: maxLines,
      minLines: minLines,
    );
  }
}
