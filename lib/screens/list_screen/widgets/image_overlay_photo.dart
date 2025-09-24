import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';

class PhotoImageOverlay extends StatelessWidget {
  final dynamic photo;

  const PhotoImageOverlay({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, ColorClass.black.withOpacity(0.7)],
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: CustomText(
            photo.title,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            maxLines: 2,
            color: ColorClass.white,
          ),
        ),
      ),
    );
  }
}
