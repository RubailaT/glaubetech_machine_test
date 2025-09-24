import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/components/custom_app_bar.dart';
import 'package:glaubetech_test_app/screens/list_screen/widgets/list_photo.dart';
import 'package:provider/provider.dart';
import 'package:glaubetech_test_app/providers/photo_provider.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showScrollToTop = false;

  @override
  void initState() {
    super.initState();
    _initializeScreen();
    _setupScrollListener();
  }

  void _initializeScreen() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PhotoProvider>().fetchPhotos(context);
    });
  }

  void _setupScrollListener() {
    _scrollController.addListener(() {
      final shouldShow = _scrollController.offset > 400;
      if (shouldShow != _showScrollToTop) {
        setState(() {
          _showScrollToTop = shouldShow;
        });
      }

      // Trigger pagination when near the bottom
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        context.read<PhotoProvider>().fetchMorePhotos();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? ColorClass.bgDark1 : ColorClass.white,
      appBar: CustomAppBar(isDarkMode: isDarkMode, title: 'Gallery'),
      body: Consumer<PhotoProvider>(
        builder: (context, photoProvider, child) {
          // Using AppUtils common statesx
          if (photoProvider.isLoading) {
            return AppUtils.fullScreenLoadingState(
              isDarkMode: isDarkMode,
              message: 'Loading photos...',
            );
          }

          if (photoProvider.errorMessage.isNotEmpty) {
            return AppUtils.fullScreenErrorState(
              isDarkMode: isDarkMode,
              title: 'Failed to load photos',
              message:
                  'Something went wrong while fetching the photos. Please check your internet connection and try again.',
              onRetry: () => context.read<PhotoProvider>().fetchPhotos(context),
            );
          }

          if (photoProvider.photos.isEmpty) {
            return AppUtils.fullScreenEmptyState(
              isDarkMode: isDarkMode,
              title: 'No photos available',
              message: 'There are no photos to display at the moment',
              icon: Icons.photo_library_outlined,
            );
          }

          // Show photo list
          return PhotoList(
            photoProvider: photoProvider,
            isDarkMode: isDarkMode,
            scrollController: _scrollController,
            showScrollToTop: _showScrollToTop,
          );
        },
      ),
    );
  }
}
