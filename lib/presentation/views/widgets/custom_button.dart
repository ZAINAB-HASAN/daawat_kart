import 'package:daawat_kart/core/theme/color/app_colors.dart';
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
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isOutline = type == ButtonType.outline;

    return SizedBox(
      width: double.infinity,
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
          children: [
            if (icon != null) ...[
              icon!,
              SizedBox(width: 8),
            ],
            Text(
              title,
              style: TextStyle(
                color: isOutline ? borderColor : textColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}