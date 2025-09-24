import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:glaubetech_test_app/components/custom_drop_down.dart';
import 'package:glaubetech_test_app/components/custom_app_bar.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/providers/country_provider.dart';
import 'package:glaubetech_test_app/screens/country_screen/widgtes/population_card.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class CountryScreen extends StatefulWidget {
  const CountryScreen({super.key});

  @override
  State<CountryScreen> createState() => _CountryScreenState();
}

class _CountryScreenState extends State<CountryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CountryProvider>().fetchCountries(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? ColorClass.bgDark1 : ColorClass.white,
      appBar: CustomAppBar(isDarkMode: isDarkMode, title: 'Countries'),
      body: Consumer<CountryProvider>(
        builder: (context, countryProvider, child) {
          if (countryProvider.isDataLoading) {
            return AppUtils.fullScreenLoadingState(
              isDarkMode: isDarkMode,
              message: 'Loading countries...',
            );
          }

          if (countryProvider.countryList.isEmpty) {
            return AppUtils.fullScreenEmptyState(
              isDarkMode: isDarkMode,
              title: 'No Countries Available',
              icon: Icons.public,
            );
          }

          final selectedCountry = countryProvider.selectedCountry();

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  'Select a Country',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: isDarkMode ? ColorClass.white : ColorClass.textWelcome,
                ),
                kHeight(8),
                CustomText(
                  'Choose a country to view population data (${countryProvider.countryList.length} available)',
                  fontSize: 14,
                  color: isDarkMode
                      ? ColorClass.textLightGray
                      : ColorClass.textSlateGray,
                ),
                kHeight(16),

                // Country Dropdown
                CustomDropDown<int>(
                  hint: 'Choose a country',
                  value: countryProvider.selectedCountryIndex,
                  items: countryProvider.countryList
                      .asMap()
                      .entries
                      .map(
                        (entry) => DropdownMenuItem<int>(
                          value: entry.key,
                          child: CustomText(
                            entry.value.country,
                            fontSize: 16,
                            color: isDarkMode
                                ? ColorClass.white
                                : ColorClass.textWelcome,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (index) {
                    if (index != null) {
                      countryProvider.setSelectedCountryByIndex(index);
                    }
                  },
                ),

                kHeight(24),

                Expanded(
                  child: selectedCountry != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Country header
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  color: ColorClass.indigo500,
                                  size: 24,
                                ),
                                kWidth(8),
                                Expanded(
                                  child: CustomText(
                                    selectedCountry.country,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: isDarkMode
                                        ? ColorClass.white
                                        : ColorClass.textWelcome,
                                  ),
                                ),
                              ],
                            ),
                            kHeight(8),
                            CustomText(
                              '${selectedCountry.populationCounts.length} population records found',
                              fontSize: 14,
                              color: isDarkMode
                                  ? ColorClass.textLightGray
                                  : ColorClass.textSlateGray,
                            ),
                            kHeight(16),

                            // Population List
                            Expanded(
                              child: selectedCountry.populationCounts.isEmpty
                                  ? AppUtils.fullScreenEmptyState(
                                      isDarkMode: isDarkMode,
                                      message: 'No population data available',
                                    )
                                  : ListView.builder(
                                      itemCount: selectedCountry
                                          .populationCounts
                                          .length,
                                      itemBuilder: (context, index) {
                                        final data = selectedCountry
                                            .populationCounts[index];
                                        return PopulationCard(
                                          populationData: data,
                                          index: index,
                                          isDarkMode: isDarkMode,
                                        );
                                      },
                                    ),
                            ),
                          ],
                        )
                      : AppUtils.fullScreenEmptyState(
                          isDarkMode: isDarkMode,
                          message: 'Select a country above',
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
