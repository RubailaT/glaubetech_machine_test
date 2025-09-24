import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/screens/login_screen/login_screen.dart';
import 'package:glaubetech_test_app/screens/bottom_navigation_screen/bottom_navigtaion_screen.dart.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';
import 'package:provider/provider.dart';
import 'package:glaubetech_test_app/providers/auth_provider.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController animationController;
  late final Animation<double> fadeAnimation;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeIn),
    );

    animationController.forward();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    final authProvider = context.read<AuthProvider>();
    await authProvider.checkLoginStatus();

    AppUtils.navigateTo(
      context,
      authProvider.isLoggedIn
          ? const BottomNavigationScreen()
          : const LoginScreen(),
    );
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? ColorClass.bgDark1 : ColorClass.white,
      body: Center(
        child: FadeTransition(
          opacity: fadeAnimation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo
              AppUtils.customContainer(
                width: 120,
                height: 120,
                borderRadius: 24,
                color: ColorClass.indigo500,
                boxShadow: [
                  BoxShadow(
                    color: ColorClass.indigo500.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
                child: const Icon(
                  Icons.apps,
                  size: 60,
                  color: ColorClass.white,
                ),
              ),
              kHeight(32),

              CustomText(
                'Welcome',
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? ColorClass.white : ColorClass.textWelcome,
              ),

              kHeight(48),
              SizedBox(
                width: 200,
                child: AppUtils.fullScreenLoadingState(isDarkMode: isDarkMode),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
