import 'package:flutter/material.dart';
import 'dart:async';
import 'package:glaubetech_test_app/models/photo_model.dart';
import 'package:glaubetech_test_app/utils/get_service_utils.dart';
import 'package:glaubetech_test_app/constants/api_urls.dart';
import 'dart:convert';

class PhotoProvider with ChangeNotifier {
  List<Photo> allPhotos = [];
  List<Photo> photos = [];
  bool isLoading = false;
  bool isLoadingMore = false;
  String errorMessage = '';
  int perPage = 20;
  int currentPage = 0;

  Future<void> fetchPhotos(BuildContext context) async {
    isLoading = true;
    errorMessage = '';
    notifyListeners();

    try {
      final response = await GetServiceUtils.fetchData(
        ApiUrls.photosApi,
        context,
      );
      final List<dynamic> photosJson = json.decode(response);

      allPhotos = photosJson.map((json) => Photo.fromJson(json)).toList();
      currentPage = 1;
      photos = allPhotos.take(perPage).toList(); // Show first 20
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchMorePhotos() async {
    if (isLoadingMore) return;

    if (currentPage * perPage >= allPhotos.length) return; // No more photos

    isLoadingMore = true;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 3));

    currentPage++;
    final nextItems = allPhotos
        .skip((currentPage - 1) * perPage)
        .take(perPage)
        .toList();
    photos.addAll(nextItems);

    isLoadingMore = false;
    notifyListeners();
  }

  bool get hasMore => currentPage * perPage < allPhotos.length;
}
