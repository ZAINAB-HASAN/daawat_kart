import 'dart:async';
import 'package:daawat_kart/core/constants/assets/app_string.dart';
import 'package:daawat_kart/core/theme/color/app_colors.dart';
import 'package:daawat_kart/core/theme/font/m_font_style.dart';
import 'package:daawat_kart/presentation/views/widgets/custom_button.dart';
import 'package:daawat_kart/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final int otpLength = 6;
  final List<TextEditingController> controllers =
  List.generate(6, (_) => TextEditingController());

  int secondsRemaining = 30;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsRemaining == 0) {
        t.cancel();
      } else {
        setState(() => secondsRemaining--);
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    for (var c in controllers) {
      c.dispose();
    }
    super.dispose();
  }

  String getOtp() => controllers.map((e) => e.text).join();

  void verifyOtp() {
    String otp = getOtp();
    Get.offAllNamed(RouteName.homeScreen);
    debugPrint("OTP : $otp");
  }

  Widget otpBox(int index) {
    return SizedBox(
      width: 48,
      child: TextField(
        controller: controllers[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: mTextStyle26(
          mFontWeight: FontWeight.bold,
          textColor: AppColors.maroonTextColor,
        ),
        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: AppColors.whiteColor,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
            BorderSide(color: AppColors.mediumYellowHighlightsColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
            BorderSide(color: AppColors.maroonTextColor, width: 2),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < otpLength - 1) {
            FocusScope.of(context).nextFocus();
          }
          if (value.isEmpty && index > 0) {
            FocusScope.of(context).previousFocus();
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightYellowBgColor,
      appBar: AppBar(
        title: Text(AppString.sendOTP),
        centerTitle: true,
        backgroundColor: AppColors.lightYellowBgColor,
        elevation: 0,
        foregroundColor: AppColors.maroonTextColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),

              /// TITLE
              Text(
                "Verify OTP",
                style:
                mTextStyle26(mFontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                "Enter the 6-digit code sent to your mobile number",
                style: TextStyle(color: Colors.grey.shade700),
              ),

              const SizedBox(height: 40),

              /// OTP BOXES
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:
                List.generate(otpLength, (index) => otpBox(index)),
              ),

              const SizedBox(height: 40),

              /// VERIFY BUTTON
              CustomButton(
                title: "Verify OTP",
                width: 200,
                onTap: verifyOtp,
              ),

              const SizedBox(height: 25),

              /// RESEND
              Center(
                child: secondsRemaining == 0
                    ? TextButton(
                  onPressed: () {
                    setState(() => secondsRemaining = 30);
                    startTimer();
                  },
                  child: Text(
                    "Resend OTP",
                    style: TextStyle(
                      color: AppColors.maroonTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
                    : Text(
                  "Resend OTP in 00:$secondsRemaining",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}