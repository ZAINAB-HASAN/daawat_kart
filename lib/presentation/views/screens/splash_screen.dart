import 'package:daawat_kart/core/constants/assets/app_images.dart';
import 'package:daawat_kart/core/constants/assets/app_string.dart';
import 'package:daawat_kart/core/theme/color/app_colors.dart';
import 'package:daawat_kart/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> scaleAnimation;
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );

    /// LOGO SCALE
    scaleAnimation = Tween(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    /// LOGO FADE
    fadeAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    /// TEXT SLIDE
    slideAnimation = Tween(begin: const Offset(0, 1), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
      ),
    );

    _controller.forward();

    /// Navigate ONLY after animation completes
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 400), () {
          Get.offAllNamed(RouteName.loginScreen);
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.maroonTextColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// LOGO
            FadeTransition(
              opacity: fadeAnimation,
              child: ScaleTransition(
                scale: scaleAnimation,
                child: CircleAvatar(
                  radius: 65,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage(AppImages.logo),
                ),
              ),
            ),

            const SizedBox(height: 25),

            /// TAGLINE
            SlideTransition(
              position: slideAnimation,
              child: FadeTransition(
                opacity: fadeAnimation,
                child: Text(
                  AppString.splashText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController lineController;
  late AnimationController imageController;
  late AnimationController textController;

  late Animation<double> lineAnimation;
  late Animation<double> imageAnimation;
  late Animation<double> textAnimation;

  bool showImage = false;
  bool showText = false;

  @override
  void initState() {
    super.initState();

    /// 🔶 Line Animation
    lineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    lineAnimation = Tween<double>(begin: 0, end: 120).animate(lineController);

    /// 🔶 Image Animation
    imageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    imageAnimation = CurvedAnimation(
      parent: imageController,
      curve: Curves.easeOut,
    );

    /// 🔶 Text Animation
    textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    textAnimation = CurvedAnimation(
      parent: textController,
      curve: Curves.easeIn,
    );

    startAnimation();
  }

  Future<void> startAnimation() async {
    /// 1️⃣ Line runs
    await lineController.forward();

    /// 2️⃣ Show image
    setState(() => showImage = true);
    await imageController.forward();

    /// 3️⃣ Show text
    setState(() => showText = true);
    textController.forward();
  }

  @override
  void dispose() {
    lineController.dispose();
    imageController.dispose();
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const Spacer(),

              /// 🔶 Logo
              CircleAvatar(
                radius: 65,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage(AppImages.logo),
              ),

              */ /*Container(
                height: 90,
                width: 90,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.orangeColor,
                ),
                child: const Icon(
                  Icons.restaurant,
                  color: Colors.white,
                  size: 36,
                ),
              ),*/ /*
              const SizedBox(height: 20),

              Text(
                AppString.appName,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffA33B1F),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "CURATED GASTRONOMY DELIVERED",
                style: TextStyle(fontSize: 11, letterSpacing: 1.5),
              ),

              const SizedBox(height: 30),

              /// 🔥 Animated Line
              SizedBox(
                width: 120,
                child: Stack(
                  children: [
                    Container(height: 3, color: Colors.grey.shade300),
                    AnimatedBuilder(
                      animation: lineAnimation,
                      builder: (_, __) {
                        return Container(
                          width: lineAnimation.value,
                          height: 3,
                          color: const Color(0xffD95D2A),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const Spacer(),

              /// 🔥 Salad Image Appears AFTER line animation
              if (showImage)
                FadeTransition(
                  opacity: imageAnimation,
                  child: ScaleTransition(
                    scale: imageAnimation,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 28),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xffE4BFA4),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Image.asset(
                        AppImages.salad,
                        height: 160,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 25),

              /// 🔥 Text appears LAST
              if (showText)
                FadeTransition(
                  opacity: textAnimation,
                  child: Text(
                    AppString.est2024,
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.2,
                      color: Colors.black45,
                    ),
                  ),
                ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}*/
