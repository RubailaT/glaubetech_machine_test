import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/screens/list_screen/widgets/image_overlay_photo.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class PhotoImage extends StatelessWidget {
  final dynamic photo;
  final bool isDarkMode;

  const PhotoImage({super.key, required this.photo, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(12),
        bottomRight: Radius.circular(12),
      ),
      child: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: 200,
            child: AppUtils.cachedNetworkImageWidget(
              photo.url,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 200,
            ),
          ),
          PhotoImageOverlay(photo: photo),
        ],
      ),
    );
  }
}
