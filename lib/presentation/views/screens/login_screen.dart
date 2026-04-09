import 'package:daawat_kart/core/constants/assets/app_string.dart';
import 'package:daawat_kart/core/theme/color/app_colors.dart';
import 'package:daawat_kart/core/theme/font/m_font_style.dart';
import 'package:daawat_kart/presentation/views/widgets/custom_button.dart';
import 'package:daawat_kart/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightYellowBgColor,

      appBar: AppBar(title: Text(AppString.login),centerTitle: true,backgroundColor: AppColors.lightYellowBgColor,),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 40),

                      // TITLE
                      Text(
                        AppString.welcome,
                        style: mTextStyle26(mFontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Login to continue",
                        style: TextStyle(color: Colors.grey),
                      ),

                      SizedBox(height: 40),

                      // PHONE FIELD
                      TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          prefixText: AppString.indianCodeForMobile,
                          prefixIcon: Icon(Icons.phone, size: 20),
                          hintText: AppString.hintForMobileNumber,
                          labelText: AppString.mobNum,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      // OTP BUTTON
                      CustomButton(
                        title: AppString.sendOTP,
                        width: double.infinity,
                        onTap: () => Get.offAndToNamed(RouteName.otpScreen),
                      ),
                      SizedBox(height: 20),

                      Row(
                        children: [
                          Expanded(child: Divider()),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Text("OR"),
                          ),
                          Expanded(child: Divider()),
                        ],
                      ),

                      SizedBox(height: 20),

                      /// GOOGLE BUTTON
                      CustomButton(
                        width: double.infinity,
                        title: AppString.continueWithGoogle,
                        type: ButtonType.outline,
                        borderColor: AppColors.maroonTextColor,
                        icon: Icon(Icons.g_mobiledata, color: AppColors.maroonTextColor),
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
