import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:http/http.dart' as http;
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';

class AppUtils {
  ///To check internet connection
  static Future<bool> hasInternet() async {
    if (kIsWeb) {
      return true;
    } else {
      try {
        final url = Uri.parse('https://www.google.com');
        final response = await http.get(url);
        return kIsWeb ? true : response.statusCode == 200;
      } catch (e) {
        return kIsWeb
            ? true
            : false; // Request failed, so no internet connection
      }
    }
  }

  static showToast(
    BuildContext context,
    String labelText,
    String message,
    bool isSuccess,
  ) {
    toastification.show(
      context: context,
      autoCloseDuration: const Duration(seconds: 3),
      title: CustomText(
        labelText,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: isSuccess ? ColorClass.lightGreenDark : ColorClass.errorColor,
      ),
      description: CustomText(
        message,
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: ColorClass.textSlateGray,
      ),
      alignment: Alignment.bottomCenter,
      animationDuration: const Duration(milliseconds: 500),
      icon: Icon(
        isSuccess ? Icons.check_circle : Icons.error_outline_rounded,
        color: isSuccess ? ColorClass.lightGreenDark : ColorClass.errorColor,
      ),
      showIcon: true,
      primaryColor: isSuccess
          ? ColorClass.lightGreenDark
          : ColorClass.errorColor,
      backgroundColor: ColorClass.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 8,
          offset: const Offset(0, 2),
          spreadRadius: 0,
        ),
      ],
      borderSide: BorderSide(
        color: isSuccess ? ColorClass.lightGreenDark : ColorClass.errorColor,
        width: 1,
      ),
      showProgressBar: false,
      closeButtonShowType: CloseButtonShowType.onHover,
      closeOnClick: true,
      pauseOnHover: true,
      dragToClose: true,
      applyBlurEffect: false,
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      style: ToastificationStyle.minimal,
      callbacks: ToastificationCallbacks(
        onTap: (toastItem) => debugPrint('Toast ${toastItem.id} tapped'),
        onCloseButtonTap: (toastItem) =>
            debugPrint('Toast ${toastItem.id} close button tapped'),
        onAutoCompleteCompleted: (toastItem) =>
            debugPrint('Toast ${toastItem.id} auto complete completed'),
        onDismissed: (toastItem) =>
            debugPrint('Toast ${toastItem.id} dismissed'),
      ),
    );
  }

  static launchUrl(url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch.';
    }
  }

  /// Navigate to a new screen/widget
  static navigateTo(BuildContext context, Widget widget) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => widget));
  }

  /// Show a normal snackbar with a message
  static showInSnackBarNormal(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        closeIconColor: ColorClass.white,
        showCloseIcon: true,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(5),
        backgroundColor: ColorClass.primaryColor,
        content: CustomText(
          message,
          fontSize: 15,
          color: ColorClass.white,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  static Widget noImageSupport({double size = 40}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: ColorClass.bgLightColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        Icons.image_not_supported_outlined,
        size: size * 0.5,
        color: ColorClass.gray,
      ),
    );
  }

  static Widget cachedNetworkImageWidget(
    String imageUrl, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    double borderRadius = 8,
  }) {
    // Check if the URL is empty or invalid
    if (imageUrl.isEmpty || !Uri.parse(imageUrl).hasScheme) {
      debugPrint('Invalid or empty image URL: $imageUrl');
      return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          color: ColorClass.bgLightColor,
        ),
        child: const Icon(Icons.image_not_supported, color: Colors.grey),
      );
    }

    // Helper function to safely convert to int, avoiding infinity/NaN
    int? safeToInt(double? value) {
      if (value == null || value.isInfinite || value.isNaN) {
        return null;
      }
      return value.toInt();
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      memCacheWidth: safeToInt(width),
      memCacheHeight: safeToInt(height),
      maxWidthDiskCache: safeToInt(width) != null
          ? (safeToInt(width)! * 2)
          : 800,
      maxHeightDiskCache: safeToInt(height) != null
          ? (safeToInt(height)! * 2)
          : 600,
      fadeInDuration: const Duration(milliseconds: 200),
      imageBuilder: (context, imageProvider) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          image: DecorationImage(image: imageProvider, fit: fit),
        ),
      ),
      placeholder: (context, url) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          color: ColorClass.bgLightColor,
        ),
        child: const CupertinoActivityIndicator(radius: 10),
      ),
      errorWidget: (context, url, error) {
        debugPrint('Image Error: $error for URL: $url');
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: ColorClass.bgLightColor,
          ),
          child: const Icon(Icons.error_outline, color: Colors.red),
        );
      },
    );
  }

  static loadingWidget(BuildContext context, double? size) {
    return SizedBox(
      height: size,
      child: const Center(child: CupertinoActivityIndicator(radius: 10.0)),
    );
  }

  static loadingWidgetWhite(BuildContext context, double? size) {
    return SizedBox(
      height: size,
      child: const Center(
        child: CupertinoActivityIndicator(radius: 10.0, color: Colors.white),
      ),
    );
  }

  static Widget customContainer({
    void Function()? onTap,
    double? height,
    double? width,
    double? borderRadius,
    Color? color,
    Widget? child,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    Border? border,
    List<BoxShadow>? boxShadow,
    Gradient? gradient,
    AlignmentGeometry? alignment,

    // Advanced border radius options
    double? topLeftRadius,
    double? topRightRadius,
    double? bottomLeftRadius,
    double? bottomRightRadius,
    BorderRadiusGeometry? customBorderRadius,

    // Linear gradient options
    List<Color>? gradientColors,
    AlignmentGeometry? gradientBegin,
    AlignmentGeometry? gradientEnd,
    List<double>? gradientStops,

    // Box shadow presets
    bool enableDefaultShadow = false,
    bool enableElevatedShadow = false,
    bool enableGlassShadow = false,

    // Additional styling
    DecorationImage? backgroundImage,
    BlendMode? backgroundBlendMode,
    BoxShape shape = BoxShape.rectangle,
  }) {
    // Handle border radius priority: customBorderRadius > individual corners > general borderRadius
    BorderRadiusGeometry? finalBorderRadius;

    if (customBorderRadius != null) {
      finalBorderRadius = customBorderRadius;
    } else if (topLeftRadius != null ||
        topRightRadius != null ||
        bottomLeftRadius != null ||
        bottomRightRadius != null) {
      finalBorderRadius = BorderRadius.only(
        topLeft: Radius.circular(topLeftRadius ?? 0),
        topRight: Radius.circular(topRightRadius ?? 0),
        bottomLeft: Radius.circular(bottomLeftRadius ?? 0),
        bottomRight: Radius.circular(bottomRightRadius ?? 0),
      );
    } else if (borderRadius != null) {
      finalBorderRadius = BorderRadius.circular(borderRadius);
    }

    // Handle gradient priority: gradient parameter > gradientColors
    Gradient? finalGradient;
    if (gradient != null) {
      finalGradient = gradient;
    } else if (gradientColors != null && gradientColors.length >= 2) {
      finalGradient = LinearGradient(
        colors: gradientColors,
        begin: gradientBegin ?? Alignment.topLeft,
        end: gradientEnd ?? Alignment.bottomRight,
        stops: gradientStops,
      );
    }

    // Handle box shadow presets
    List<BoxShadow>? finalBoxShadow = boxShadow;

    if (finalBoxShadow == null) {
      if (enableDefaultShadow) {
        finalBoxShadow = [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ];
      } else if (enableElevatedShadow) {
        finalBoxShadow = [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ];
      } else if (enableGlassShadow) {
        finalBoxShadow = [
          BoxShadow(
            color: Colors.white.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(-2, -2),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(2, 2),
          ),
        ];
      }
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        padding: padding,
        margin: margin,
        alignment: alignment,
        decoration: BoxDecoration(
          color: finalGradient == null
              ? color
              : null, // Don't use color if gradient is provided
          gradient: finalGradient,
          borderRadius: shape == BoxShape.rectangle ? finalBorderRadius : null,
          border: border,
          boxShadow: finalBoxShadow,
          image: backgroundImage,
          backgroundBlendMode: backgroundBlendMode,
          shape: shape,
        ),
        child: Center(child: child),
      ),
    );
  }

  /// CircleAvatar widget with icon support (both SVG and Material Icons)
  static Widget circleAvatarWidget({
    String? svgAssetPath,
    IconData? icon,
    Color? backgroundColor,
    Color? iconColor,
    double radius = 30.0,
    double iconSize = 24.0,
    VoidCallback? onTap,

    // New border properties
    Color? borderColor,
    double borderWidth = 0.0,
    bool enableShadow = false,
    List<BoxShadow>? customShadow,
  }) {
    assert(
      svgAssetPath != null || icon != null,
      'Either svgAssetPath or icon must be provided',
    );

    Widget avatarWidget = CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor ?? ColorClass.indigo500,
      child: svgAssetPath != null
          ? SvgPicture.asset(
              svgAssetPath,
              width: iconSize,
              height: iconSize,
              colorFilter: iconColor != null
                  ? ColorFilter.mode(iconColor, BlendMode.srcIn)
                  : null,
            )
          : Icon(icon!, size: iconSize, color: iconColor ?? ColorClass.white),
    );

    // Wrap with Container if border is needed or shadow is enabled
    if (borderColor != null && borderWidth > 0 ||
        enableShadow ||
        customShadow != null) {
      avatarWidget = Container(
        width: (radius + borderWidth) * 2,
        height: (radius + borderWidth) * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: borderColor != null && borderWidth > 0
              ? Border.all(color: borderColor, width: borderWidth)
              : null,
          boxShadow:
              customShadow ??
              (enableShadow
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ]
                  : null),
        ),
        child: avatarWidget,
      );
    }

    return GestureDetector(onTap: onTap, child: avatarWidget);
  }

  static Widget dropdownLoadingState({
    required bool isDarkMode,
    String? loadingText,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const SizedBox(
            width: 20,
            height: 20,
            child: CupertinoActivityIndicator(radius: 10.0),
          ),
          kWidth(12),
          CustomText(
            loadingText ?? 'Loading...',
            fontSize: 14,
            color: isDarkMode
                ? ColorClass.textLightGray
                : ColorClass.textSlateGray,
          ),
        ],
      ),
    );
  }

  /// Dropdown error state widget
  static Widget dropdownErrorState({
    required bool isDarkMode,
    String? errorText,
    VoidCallback? onRetry,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: ColorClass.errorColor, size: 20),
          kWidth(8),
          Expanded(
            child: CustomText(
              errorText ?? 'Failed to load data',
              fontSize: 14,
              color: ColorClass.errorColor,
            ),
          ),
          if (onRetry != null)
            GestureDetector(
              onTap: onRetry,
              child: Icon(Icons.refresh, color: ColorClass.indigo500, size: 20),
            ),
        ],
      ),
    );
  }

  /// Dropdown active state widget
  static Widget dropdownActiveState<T>({
    required bool isDarkMode,
    String? hint,
    T? value,
    required List<DropdownMenuItem<T>> items,
    ValueChanged<T?>? onChanged,
    Widget? prefixIcon,
  }) {
    return Row(
      children: [
        if (prefixIcon != null) ...[prefixIcon, kWidth(12)],
        Expanded(
          child: DropdownButton<T>(
            hint: CustomText(
              hint ?? 'Select an option',
              fontSize: 16,
              color: isDarkMode
                  ? ColorClass.textLightGray
                  : ColorClass.textSlateGray,
            ),
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            dropdownColor: isDarkMode ? ColorClass.bgDark2 : ColorClass.white,
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: isDarkMode
                  ? ColorClass.textLightGray
                  : ColorClass.textSlateGray,
            ),
            items: items,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
  // Add these essential common state methods to your AppUtils class

  /// Full screen loading state
  static Widget fullScreenLoadingState({
    required bool isDarkMode,
    String? message,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 100,
            height: 100,
            child: Center(child: CupertinoActivityIndicator(radius: 15.0)),
          ),
          kHeight(24),
          CustomText(
            message ?? 'Loading...',
            fontSize: 16,
            color: isDarkMode
                ? ColorClass.textLightGray
                : ColorClass.textSlateGray,
          ),
        ],
      ),
    );
  }

  /// Full screen error state
  static Widget fullScreenErrorState({
    required bool isDarkMode,
    String? title,
    String? message,
    required VoidCallback onRetry,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: ColorClass.errorColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Icon(
                Icons.error_outline,
                size: 64,
                color: ColorClass.errorColor,
              ),
            ),
            kHeight(24),
            CustomText(
              title ?? 'Something went wrong',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? ColorClass.white : ColorClass.textWelcome,
            ),
            kHeight(12),
            CustomText(
              message ?? 'Please try again.',
              fontSize: 14,
              textAlign: TextAlign.center,
              color: isDarkMode
                  ? ColorClass.textLightGray
                  : ColorClass.textSlateGray,
            ),
            kHeight(32),
            customContainer(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              borderRadius: 8,
              color: ColorClass.indigo500,
              enableDefaultShadow: true,
              onTap: onRetry,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.refresh, color: ColorClass.white, size: 20),
                  kWidth(8),
                  CustomText(
                    'Try Again',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: ColorClass.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Full screen empty state
  static Widget fullScreenEmptyState({
    required bool isDarkMode,
    String? title,
    String? message,
    IconData? icon,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? ColorClass.bgDark2.withOpacity(0.5)
                  : ColorClass.bgLightColor.withOpacity(0.5),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              icon ?? Icons.inbox_outlined,
              size: 64,
              color: isDarkMode
                  ? ColorClass.textLightGray
                  : ColorClass.textSlateGray,
            ),
          ),
          kHeight(24),
          CustomText(
            title ?? 'No data available',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? ColorClass.white : ColorClass.textWelcome,
          ),
          if (message != null) ...[
            kHeight(8),
            CustomText(
              message,
              fontSize: 14,
              textAlign: TextAlign.center,
              color: isDarkMode
                  ? ColorClass.textLightGray
                  : ColorClass.textSlateGray,
            ),
          ],
        ],
      ),
    );
  }

  static noDataFoundWidget({
    required String message,
    required BuildContext context,
    String? buttonText,
    VoidCallback? onButtonPressed,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon(Icons.search_off, size: 64, color: ColorClass.textSub500),
          const SizedBox(height: 16),
          CustomText(
            message,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: ColorClass.textAsh,
            textAlign: TextAlign.center,
          ),

          if (buttonText != null && onButtonPressed != null) ...[
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onButtonPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorClass.primaryColor,
                foregroundColor: ColorClass.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: CustomText(
                buttonText,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: ColorClass.white,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
