import 'package:flutter/material.dart';
import '../../core/extention/color/color_extention.dart';

class CommonButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? borderRadius;
  final BorderSide? borderSide;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isLoading;
  final bool isDisabled;
  final EdgeInsetsGeometry? padding;

  const CommonButton({
    super.key,
    required this.text,
    this.onPressed,
    this.width,
    this.height = 48,
    this.backgroundColor,
    this.textColor,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w600,
    this.borderRadius = 12,
    this.borderSide,
    this.prefixIcon,
    this.suffixIcon,
    this.isLoading = false,
    this.isDisabled = false,
    this.padding,
  });

  // Primary button
  factory CommonButton.primary({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    double? width,
    bool isLoading = false,
    bool isDisabled = false,
  }) {
    return CommonButton(
      key: key,
      text: text,
      onPressed: onPressed,
      width: width,
      backgroundColor: AppColors.primary,
      textColor: AppColors.white,
      isLoading: isLoading,
      isDisabled: isDisabled,
    );
  }

  // Outlined button
  factory CommonButton.outlined({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    double? width,
    Color? borderColor,
    bool isLoading = false,
  }) {
    return CommonButton(
      key: key,
      text: text,
      onPressed: onPressed,
      width: width,
      backgroundColor: AppColors.transparent,
      textColor: borderColor ?? AppColors.primary,
      borderSide: BorderSide(color: borderColor ?? AppColors.primary),
      isLoading: isLoading,
    );
  }

  // Text button
  factory CommonButton.text({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    Color? textColor,
  }) {
    return CommonButton(
      key: key,
      text: text,
      onPressed: onPressed,
      backgroundColor: AppColors.transparent,
      textColor: textColor ?? AppColors.primary,
      height: null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: (isDisabled || isLoading) ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.primary,
          foregroundColor: textColor ?? AppColors.white,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12),
            side: borderSide ?? BorderSide.none,
          ),
          elevation: 0,
        ),
        child: isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (prefixIcon != null) ...[
                    prefixIcon!,
                    const SizedBox(width: 8),
                  ],
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: fontWeight,
                    ),
                  ),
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
