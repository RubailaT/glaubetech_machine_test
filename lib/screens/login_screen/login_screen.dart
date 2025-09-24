import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/screens/login_screen/widgets/social_login_section.dart';
import 'package:glaubetech_test_app/screens/password_screen/password%7C-screen.dart';
import 'package:provider/provider.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';
import 'package:glaubetech_test_app/components/custom_textformfield.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/providers/auth_provider.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode
          ? ColorClass.bgDark1
          : ColorClass.white.withOpacity(0.9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Consumer<AuthProvider>(
            builder: (context, auth, child) {
              return Form(
                key: auth.formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      kHeight(20),
                      IconButton(
                        icon: Icon(
                          Icons.arrow_back,
                          color: isDarkMode
                              ? ColorClass.white
                              : ColorClass.textBlack,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      kHeight(40),
                      Row(
                        children: [
                          CustomText(
                            'Welcome Back',
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode
                                ? ColorClass.white
                                : ColorClass.textWelcome,
                          ),
                          const SizedBox(width: 8),
                          const CustomText('👋', fontSize: 32),
                        ],
                      ),
                      kHeight(8),
                      CustomText(
                        'Please enter your e-mail and password for login',
                        fontSize: 16,
                        color: isDarkMode
                            ? ColorClass.textLightGray
                            : ColorClass.textSlateGray,
                        fontWeight: FontWeight.w400,
                      ),
                      kHeight(40),

                      // Email
                      CustomText(
                        'Your Email',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDarkMode
                            ? ColorClass.white
                            : ColorClass.textBlack,
                      ),
                      kHeight(8),
                      CustomTextFormField(
                        hintText: 'example@gmail.com',
                        controller: auth.emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Please enter your email';
                          if (!value.contains('@'))
                            return 'Please enter a valid email';
                          return null;
                        },
                      ),
                      kHeight(24),

                      // Password
                      CustomText(
                        'Password',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDarkMode
                            ? ColorClass.white
                            : ColorClass.textBlack,
                      ),
                      kHeight(8),
                      CustomTextFormField(
                        hintText: '••••••••',
                        controller: auth.passwordController,
                        isPassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Please enter your password';
                          if (value.length < 6)
                            return 'Password must be at least 6 characters';
                          return null;
                        },
                      ),
                      kHeight(16),

                      // Forgot password
                      Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 20,
                            color: isDarkMode
                                ? ColorClass.textLightGray
                                : ColorClass.textSlateGray,
                          ),
                          kWidth(8),
                          GestureDetector(
                            onTap: () {
                              AppUtils.navigateTo(
                                context,
                                const NewPasswordScreen(),
                              );
                            },
                            child: CustomText(
                              'Forgot password?',
                              fontSize: 14,
                              color: isDarkMode
                                  ? ColorClass.textLightGray
                                  : ColorClass.textSlateGray,
                            ),
                          ),
                        ],
                      ),
                      kHeight(32),

                      // Login Button
                      AppUtils.customContainer(
                        width: double.infinity,
                        height: 52,
                        borderRadius: 8,
                        color: auth.isLoading
                            ? ColorClass.indigo500.withOpacity(0.6)
                            : ColorClass.indigo500,
                        enableDefaultShadow: true,
                        onTap: auth.isLoading
                            ? null
                            : () {
                                auth.handleLogin(context);
                              },
                        child: auth.isLoading
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: AppUtils.loadingWidget(context, 50),
                                  ),
                                  kWidth(12),
                                  CustomText(
                                    'Logging in...',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: ColorClass.white,
                                  ),
                                ],
                              )
                            : CustomText(
                                'Login',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: ColorClass.white,
                              ),
                      ),
                      kHeight(24),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
