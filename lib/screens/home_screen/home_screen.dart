import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/components/custom_drop_down.dart';
import 'package:provider/provider.dart';
import 'package:glaubetech_test_app/providers/auth_provider.dart';
import 'package:glaubetech_test_app/providers/country_provider.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final countryProvider = context.read<CountryProvider>();
      if (countryProvider.countryList.isEmpty) {
        countryProvider.fetchCountries(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? ColorClass.bgDark1 : ColorClass.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              kHeight(20),

              Consumer<AuthProvider>(
                builder: (context, authProvider, child) {
                  return Row(
                    children: [
                      AppUtils.customContainer(
                        width: 60,
                        height: 60,
                        borderRadius: 30,
                        color: ColorClass.indigo500,
                        child: const Icon(
                          Icons.person,
                          color: ColorClass.white,
                          size: 30,
                        ),
                      ),
                      kWidth(16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              authProvider.getGreeting(),
                              fontSize: 16,
                              color: isDarkMode
                                  ? ColorClass.textLightGray
                                  : ColorClass.textSlateGray,
                            ),
                            CustomText(
                              authProvider.userName.isNotEmpty
                                  ? authProvider.userName
                                  : 'Guest User',
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: isDarkMode
                                  ? ColorClass.white
                                  : ColorClass.textWelcome,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              kHeight(40),

              // Country Selection Section
              CustomText(
                'Select Country',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? ColorClass.white : ColorClass.textWelcome,
              ),
              kHeight(12),

              // Using CustomDropDown widget
              Consumer<CountryProvider>(
                builder: (context, countryProvider, child) {
                  return CustomDropDown<int>(
                    hint: 'Choose a country',
                    value: countryProvider.selectedCountryIndex,
                    isLoading: countryProvider.isDataLoading,
                    errorMessage: countryProvider.errorMessage,
                    loadingText: 'Loading countries...',
                    errorText: 'Failed to load countries',
                    prefixIcon: Icon(
                      Icons.public,
                      color: ColorClass.indigo500,
                      size: 20,
                    ),
                    onRetry: () {
                      countryProvider.fetchCountries(context);
                    },
                    items: countryProvider.countryList.asMap().entries.map((
                      entry,
                    ) {
                      return DropdownMenuItem<int>(
                        value: entry.key,
                        child: CustomText(
                          entry.value.country,
                          fontSize: 16,
                          color: isDarkMode
                              ? ColorClass.white
                              : ColorClass.textWelcome,
                        ),
                      );
                    }).toList(),
                    onChanged: (int? index) {
                      if (index != null) {
                        countryProvider.setSelectedCountryByIndex(index);
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
