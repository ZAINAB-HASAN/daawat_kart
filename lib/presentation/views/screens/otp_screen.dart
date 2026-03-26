import 'package:daawat_kart/core/constants/assets/app_string.dart';
import 'package:daawat_kart/core/theme/color/app_colors.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightYellowBgColor,
      appBar: AppBar(title: Text(AppString.otp)),
    );
  }
}
