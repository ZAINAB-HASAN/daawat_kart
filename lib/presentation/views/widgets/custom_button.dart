import 'package:daawat_kart/core/theme/color/app_colors.dart';
import 'package:daawat_kart/core/theme/font/m_font_style.dart';
import 'package:flutter/material.dart';

enum ButtonType { filled, outline }

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final bool isLoading;
  final ButtonType type;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final double borderRadius;
  final double height;
  final double? width;
  final Widget? icon;

  const CustomButton({
    super.key,
    required this.title,
    required this.onTap,
    this.isLoading = false,
    this.type = ButtonType.filled,
    this.backgroundColor = AppColors.maroonTextColor,
    this.borderColor = AppColors.maroonTextColor,
    this.textColor = AppColors.lightYellowBgColor,
    this.borderRadius = 12,
    this.height = 50,
    this.width,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isOutline = type == ButtonType.outline;

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: isOutline ? Colors.transparent : backgroundColor,
          disabledBackgroundColor: isOutline
              ? Colors.transparent
              : backgroundColor.withOpacity(0.6),
          side: isOutline
              ? BorderSide(color: borderColor, width: 1.5)
              : BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: isLoading
            ? SizedBox(
          height: 22,
          width: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: isOutline ? borderColor : textColor,
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            if (icon != null) ...[
              icon!,
              SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                title,
                style: mTextStyle16(
                  textColor: isOutline ? borderColor : textColor,
                  mFontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}