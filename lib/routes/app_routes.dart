import 'package:daawat_kart/presentation/views/screens/login_screen.dart';
import 'package:daawat_kart/presentation/views/screens/splash_screen.dart';
import 'package:daawat_kart/routes/route_name.dart';
import 'package:get/get.dart';

import '../presentation/views/screens/otp_screen.dart';

class AppRoutes {
  static List<GetPage> appRoutes() => [
    GetPage(name: RouteName.splashScreen, page: () => SplashScreen()),
    GetPage(name: RouteName.loginScreen, page: () => LoginScreen()),
    GetPage(name: RouteName.otpScreen, page: () => OtpScreen()),
  ];
}
