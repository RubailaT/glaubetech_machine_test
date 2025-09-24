import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';
import 'package:glaubetech_test_app/components/custom_textformfield.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode
          ? ColorClass.bgDark1
          : ColorClass.white.withOpacity(0.9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kHeight(20),

                IconButton(
                  icon: Icon(
                    Icons.arrow_back,
                    color: isDarkMode ? ColorClass.white : ColorClass.textBlack,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                kHeight(40),

                CustomText(
                  'New Password',
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? ColorClass.white : ColorClass.textWelcome,
                ),
                kHeight(8),

                CustomText(
                  'Your new password must be different from previously used passwords',
                  fontSize: 14,
                  color: isDarkMode
                      ? ColorClass.textLightGray
                      : ColorClass.textSlateGray,
                  fontWeight: FontWeight.w400,
                ),
                kHeight(40),

                // Password Field
                CustomText(
                  'Password',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDarkMode ? ColorClass.white : ColorClass.textBlack,
                ),
                kHeight(8),
                CustomTextFormField(
                  hintText: '••••••',
                  controller: passwordController,
                  isPassword: true,
                  keyboardType: TextInputType.visiblePassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters';
                    }
                    if (!RegExp(
                      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)',
                    ).hasMatch(value)) {
                      return 'Password must contain uppercase, lowercase and number';
                    }
                    return null;
                  },
                ),
                kHeight(24),

                // Confirm Password Field
                CustomText(
                  'Confirm Password',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDarkMode ? ColorClass.white : ColorClass.textBlack,
                ),
                kHeight(8),
                CustomTextFormField(
                  hintText: '••••••',
                  controller: confirmPasswordController,
                  isPassword: true,
                  keyboardType: TextInputType.visiblePassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                kHeight(32),

                // Create New Password Button
                AppUtils.customContainer(
                  width: double.infinity,
                  height: 52,
                  borderRadius: 8,
                  color: ColorClass.indigo500,
                  enableDefaultShadow: true,
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      AppUtils.showToast(
                        context,
                        'Success!',
                        'Your password has been successfully changed',
                        true,
                      );

                      Future.delayed(const Duration(seconds: 2), () {
                        Navigator.of(context).pop();
                      });
                    }
                  },
                  child: CustomText(
                    'Create New Password',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: ColorClass.white,
                  ),
                ),
                kHeight(20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
