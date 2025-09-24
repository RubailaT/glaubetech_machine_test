import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/components/custom_app_bar.dart';
import 'package:glaubetech_test_app/screens/settings_screen/widgets/logout_button.dart';
import 'package:glaubetech_test_app/screens/settings_screen/widgets/profile_card.dart';
import 'package:provider/provider.dart';
import 'package:glaubetech_test_app/providers/auth_provider.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: isDarkMode ? ColorClass.bgDark1 : ColorClass.white,
      appBar: CustomAppBar(isDarkMode: isDarkMode, title: 'Settings'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ProfileCard(authProvider: authProvider, isDarkMode: isDarkMode),
            kHeight(40),
            LogoutButton(authProvider: authProvider, isDarkMode: isDarkMode),
          ],
        ),
      ),
    );
  }
}
