import 'package:daawat_kart/core/constants/assets/app_images.dart';
import 'package:daawat_kart/core/theme/color/app_colors.dart';
import 'package:daawat_kart/presentation/views/widgets/custom_appbar.dart';
import 'package:daawat_kart/presentation/views/widgets/custom_button.dart';
import 'package:daawat_kart/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(),
      backgroundColor: AppColors.lightYellowBgColor,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.bgImg),
                alignment: AlignmentGeometry.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
          ),
          const SizedBox(height: 80),
          CustomButton(
            title: 'Party Order',
            width: 200,
            onTap: () => Get.offAllNamed(RouteName.orderScreen),
          ),
          const SizedBox(height: 30),
          CustomButton(
            title: 'Regular Order',
            width: 200,
            onTap: () => Get.offAllNamed(RouteName.orderScreen),
          ),
        ],
      ),
    );
  }
}
