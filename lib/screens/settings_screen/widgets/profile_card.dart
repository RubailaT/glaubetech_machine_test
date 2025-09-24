import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/providers/auth_provider.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class ProfileCard extends StatelessWidget {
  final AuthProvider authProvider;
  final bool isDarkMode;

  const ProfileCard({
    super.key,
    required this.authProvider,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final userName = authProvider.userName.isNotEmpty
        ? authProvider.userName
        : 'Guest User';
    final userEmail = authProvider.userEmail.isNotEmpty
        ? authProvider.userEmail
        : 'No email provided';

    return AppUtils.customContainer(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      borderRadius: 16,
      color: isDarkMode ? ColorClass.bgDark2 : ColorClass.white,
      enableDefaultShadow: true,
      child: Row(
        children: [
          // Avatar
          AppUtils.customContainer(
            width: 60,
            height: 60,
            borderRadius: 30,
            color: ColorClass.indigo500,
            child: CustomText(
              userName.isNotEmpty ? userName[0].toUpperCase() : '',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: ColorClass.white,
              textAlign: TextAlign.center,
            ),
          ),
          kWidth(16),

          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  userName,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? ColorClass.white : ColorClass.textWelcome,
                ),
                kHeight(4),
                CustomText(
                  userEmail,
                  fontSize: 14,
                  color: isDarkMode
                      ? ColorClass.textLightGray
                      : ColorClass.textSlateGray,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
