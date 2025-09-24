import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/screens/list_screen/widgets/header_photo.dart';
import 'package:glaubetech_test_app/screens/list_screen/widgets/image_photo.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class PhotoCard extends StatelessWidget {
  final dynamic photo;
  final bool isDarkMode;
  final int index;

  const PhotoCard({
    super.key,
    required this.photo,
    required this.isDarkMode,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 4.0),
      child: AppUtils.customContainer(
        margin: const EdgeInsets.only(bottom: 16),
        borderRadius: 12,
        color: isDarkMode ? ColorClass.bgDark2 : ColorClass.white,
        enableDefaultShadow: true,
        // onTap: () => _showPhotoDetails(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PhotoHeader(photo: photo, index: index, isDarkMode: isDarkMode),
            PhotoImage(photo: photo, isDarkMode: isDarkMode),
          ],
        ),
      ),
    );
  }
}
