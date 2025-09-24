import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';

class PhotoHeader extends StatelessWidget {
  final dynamic photo;
  final int index;
  final bool isDarkMode;

  const PhotoHeader({
    super.key,
    required this.photo,
    required this.index,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          kWidth(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  'Photo ${photo.id}',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDarkMode ? ColorClass.white : ColorClass.indigo500,
                ),
                CustomText(
                  'Album ${photo.albumId}',
                  fontSize: 12,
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
