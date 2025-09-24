import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/providers/photo_provider.dart';
import 'package:glaubetech_test_app/screens/list_screen/widgets/card_photo.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class PhotoList extends StatelessWidget {
  final PhotoProvider photoProvider;
  final bool isDarkMode;
  final ScrollController scrollController;
  final bool showScrollToTop;

  const PhotoList({
    super.key,
    required this.photoProvider,
    required this.isDarkMode,
    required this.scrollController,
    required this.showScrollToTop,
  });

  @override
  Widget build(BuildContext context) {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent - 200 &&
          !photoProvider.isLoadingMore &&
          photoProvider.hasMore) {
        photoProvider.fetchMorePhotos();
      }
    });

    return Stack(
      children: [
        ListView.builder(
          controller: scrollController,
          itemCount:
              photoProvider.photos.length + (photoProvider.hasMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index < photoProvider.photos.length) {
              final photo = photoProvider.photos[index];
              return PhotoCard(
                photo: photo,
                isDarkMode: isDarkMode,
                index: index,
              );
            } else {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: AppUtils.loadingWidget(context, 50),
              );
            }
          },
        ),
        if (showScrollToTop)
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton(
              focusColor: ColorClass.indigo500,
              backgroundColor: isDarkMode
                  ? ColorClass.textAshBlack
                  : ColorClass.indigo500,
              onPressed: () {
                scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                );
              },
              child: const Icon(Icons.keyboard_arrow_up),
            ),
          ),
      ],
    );
  }
}
