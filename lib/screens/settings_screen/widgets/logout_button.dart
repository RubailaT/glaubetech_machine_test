import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/providers/auth_provider.dart';
import 'package:glaubetech_test_app/screens/login_screen/login_screen.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class LogoutButton extends StatelessWidget {
  final AuthProvider authProvider;
  final bool isDarkMode;

  const LogoutButton({
    super.key,
    required this.authProvider,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return AppUtils.customContainer(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      borderRadius: 12,
      color: ColorClass.errorColor.withOpacity(0.1),
      border: Border.all(color: ColorClass.errorColor.withOpacity(0.3)),
      onTap: () => _showLogoutDialog(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.logout, color: ColorClass.errorColor, size: 20),
          kWidth(8),
          CustomText(
            'Logout',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: ColorClass.errorColor,
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: isDarkMode ? ColorClass.bgDark2 : ColorClass.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: CustomText(
            'Confirm Logout',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? ColorClass.white : ColorClass.textWelcome,
          ),
          content: CustomText(
            'Are you sure you want to logout?',
            fontSize: 14,
            color: isDarkMode
                ? ColorClass.textLightGray
                : ColorClass.textSlateGray,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: CustomText(
                'Cancel',
                color: isDarkMode
                    ? ColorClass.textLightGray
                    : ColorClass.textSlateGray,
              ),
            ),
            AppUtils.customContainer(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              borderRadius: 8,
              color: ColorClass.errorColor,
              onTap: () async {
                Navigator.pop(context);
                await authProvider.logout();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              child: CustomText(
                'Logout',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ColorClass.white,
              ),
            ),
          ],
        );
      },
    );
  }
}
