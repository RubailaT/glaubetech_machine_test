import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/constants/api_urls.dart';
import 'package:glaubetech_test_app/models/country_model.dart';
import 'package:glaubetech_test_app/utils/get_service_utils.dart';

class CountryProvider extends ChangeNotifier {
  bool isDataLoading = false;
  String errorMessage = '';
  List<Country> countryList = [];
  int? selectedCountryIndex;

  Future<void> fetchCountries(BuildContext context) async {
    if (isDataLoading) return;

    isDataLoading = true;
    errorMessage = '';
    notifyListeners();

    try {
      final response = await GetServiceUtils.fetchData(
        ApiUrls.countriesApi,
        context,
      );
      final Map<String, dynamic> jsonResponse = json.decode(response);
      final List<dynamic> countriesJson = jsonResponse['data'];

      countryList = countriesJson
          .map((json) => Country.fromJson(json))
          .toList();

      final seen = <String>{};
      countryList = countryList.where((c) => seen.add(c.country)).toList();
    } catch (e) {
      errorMessage = e?.toString() ?? 'Unknown error';
      debugPrint('CountryProvider error: $e');
    } finally {
      isDataLoading = false;
      notifyListeners();
    }
  }

  void setSelectedCountryByIndex(int index) {
    selectedCountryIndex = index;
    notifyListeners();
  }

  Country? selectedCountry() {
    if (selectedCountryIndex != null &&
        selectedCountryIndex! < countryList.length) {
      return countryList[selectedCountryIndex!];
    }
    return null;
  }
}
