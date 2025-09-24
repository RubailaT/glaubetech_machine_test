import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/icon_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        // Google Sign In
        AppUtils.customContainer(
          width: double.infinity,
          height: 52,
          borderRadius: 8,
          color: isDarkMode ? ColorClass.bgDark2 : ColorClass.white,
          border: Border.all(
            color: isDarkMode
                ? ColorClass.textFormFieldBorder.withOpacity(0.3)
                : ColorClass.textFormFieldBorder,
          ),
          enableDefaultShadow: true,
          onTap: () => AppUtils.showToast(
            context,
            'Coming Soon',
            'Google sign-in will be available in a future update',
            true,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(IconClass.googleIconRed, height: 24, width: 24),
              kWidth(12),
              CustomText(
                'Sign in with Google',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isDarkMode ? ColorClass.white : ColorClass.textBlack,
              ),
            ],
          ),
        ),
        kHeight(16),

        // Apple Sign In
        AppUtils.customContainer(
          width: double.infinity,
          height: 52,
          borderRadius: 8,
          color: isDarkMode ? ColorClass.bgDark2 : ColorClass.white,
          border: Border.all(
            color: isDarkMode
                ? ColorClass.textFormFieldBorder.withOpacity(0.3)
                : ColorClass.textFormFieldBorder,
          ),
          enableDefaultShadow: true,
          onTap: () => AppUtils.showToast(
            context,
            'Coming Soon',
            'Apple sign-in will be available in a future update',
            true,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.apple,
                size: 24,
                color: isDarkMode ? ColorClass.white : ColorClass.textBlack,
              ),
              kWidth(12),
              CustomText(
                'Sign in with Apple ID',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isDarkMode ? ColorClass.white : ColorClass.textBlack,
              ),
            ],
          ),
        ),
        kHeight(24),

        // Create Account
        Center(
          child: GestureDetector(
            onTap: () => AppUtils.showToast(
              context,
              'Coming Soon',
              'Account registration will be available in a future update',
              true,
            ),
            child: CustomText(
              'Create Account',
              fontSize: 16,
              color: isDarkMode
                  ? ColorClass.textLightGray
                  : ColorClass.textSlateGray,
              underline: true,
            ),
          ),
        ),
      ],
    );
  }
}
