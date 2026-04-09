import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:daawat_kart/core/theme/color/app_colors.dart';
import 'package:daawat_kart/presentation/controllers/bottom_nav_controller.dart';

class BottomNavigationScreen extends StatelessWidget {
  BottomNavigationScreen({super.key});

  final BottomNavController controller =
  Get.put(BottomNavController());

  final List<Widget> pages = const [
    Center(child: Text("Home Screen")),
    Center(child: Text("Orders Screen")),
    Center(child: Text("Cart Screen")),
    Center(child: Text("Profile Screen")),
  ];

  final List<String> titles = const [
    "Home",
    "Orders",
    "Cart",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
            backgroundColor: Colors.grey.shade100,
        extendBody: true,

        // ✅ Dynamic Title
        appBar: AppBar(
          elevation: 30,
          centerTitle: true,
          backgroundColor:AppColors.lightYellowBgColor,
          title: Text(
            titles[controller.currentIndex.value],
            style: TextStyle(
              color: AppColors.maroonTextColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        body: pages[controller.currentIndex.value],

        // ⭐ PREMIUM FLOATING BAR
        bottomNavigationBar: _premiumBottomBar(),
      ),
    );
  }

  // ================= PREMIUM BAR =================

  Widget _premiumBottomBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        child: Container(
          height: 65, // ✅ reduced height (important)
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                blurRadius: 18,
                color: Colors.black.withOpacity(.12),
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Obx(
                () => Row(
              children: List.generate(
                4,
                    (index) => Expanded(
                  child: _navItem(index),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= NAV ITEM =================

  Widget _navItem(int index) {
    final icons = [
      Icons.home_rounded,
      Icons.receipt_long_rounded,
      Icons.shopping_cart_rounded,
      Icons.person_rounded,
    ];

    final labels = [
      "Home",
      "Orders",
      "Cart",
      "Profile",
    ];

    bool isSelected = controller.currentIndex.value == index;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => controller.changeIndex(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min, // ✅ FIX
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 250),
              scale: isSelected ? 1.15 : 1,
              child: Icon(
                icons[index],
                size: 24,
                color: isSelected
                    ? AppColors.maroonTextColor
                    : Colors.grey,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              labels[index],
              overflow: TextOverflow.ellipsis, // ✅ FIX
              style: TextStyle(
                fontSize: 11,
                fontWeight:
                isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected
                    ? AppColors.maroonTextColor
                    : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}