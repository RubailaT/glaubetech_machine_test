import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class CustomDropDown<T> extends StatelessWidget {
  final String? hint;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback? onRetry;
  final String? loadingText;
  final String? errorText;
  final Widget? prefixIcon;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;

  const CustomDropDown({
    super.key,
    this.hint,
    this.value,
    required this.items,
    this.onChanged,
    this.isLoading = false,
    this.errorMessage,
    this.onRetry,
    this.loadingText,
    this.errorText,
    this.prefixIcon,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius = 8,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return AppUtils.customContainer(
      width: double.infinity,
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      borderRadius: borderRadius,
      color:
          backgroundColor ??
          (isDarkMode ? ColorClass.bgDark2 : ColorClass.white),
      border: Border.all(
        color:
            borderColor ??
            (isDarkMode
                ? ColorClass.textFormFieldBorder.withOpacity(0.3)
                : ColorClass.textFormFieldBorder),
      ),
      enableDefaultShadow: true,
      child: _buildContent(isDarkMode),
    );
  }

  Widget _buildContent(bool isDarkMode) {
    if (isLoading) {
      return AppUtils.dropdownLoadingState(
        isDarkMode: isDarkMode,
        loadingText: loadingText,
      );
    }

    if (errorMessage != null && errorMessage!.isNotEmpty) {
      return AppUtils.dropdownErrorState(
        isDarkMode: isDarkMode,
        errorText: errorText,
        onRetry: onRetry,
      );
    }

    return AppUtils.dropdownActiveState<T>(
      isDarkMode: isDarkMode,
      hint: hint,
      value: value,
      items: items,
      onChanged: onChanged,
      prefixIcon: prefixIcon,
    );
  }
}
