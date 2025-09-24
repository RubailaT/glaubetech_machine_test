import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isDarkMode;
  final String title;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.isDarkMode,
    required this.title,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: CustomText(
        title,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: isDarkMode ? ColorClass.white : ColorClass.textWelcome,
      ),
      backgroundColor: isDarkMode ? ColorClass.bgDark2 : ColorClass.white,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
