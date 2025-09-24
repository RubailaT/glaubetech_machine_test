import 'package:flutter/material.dart';
import 'package:glaubetech_test_app/components/custom_text.dart';
import 'package:glaubetech_test_app/constants/color_class.dart';
import 'package:glaubetech_test_app/constants/sized_box.dart';
import 'package:glaubetech_test_app/utils/app_utils.dart';

class PopulationCard extends StatelessWidget {
  final dynamic populationData;
  final int index;
  final bool isDarkMode;
  const PopulationCard({
    super.key,
    required this.populationData,
    required this.index,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return AppUtils.customContainer(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      borderRadius: 8,
      color: isDarkMode ? ColorClass.bgDark2 : ColorClass.white,
      enableDefaultShadow: true,
      child: Row(
        children: [
          AppUtils.customContainer(
            width: 32,
            height: 32,
            borderRadius: 16,
            color: ColorClass.indigo500.withOpacity(0.1),
            child: CustomText(
              '${index + 1}',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: ColorClass.indigo500,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kHeight(4),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 12,
                      color: isDarkMode
                          ? ColorClass.textLightGray
                          : ColorClass.textSlateGray,
                    ),
                    const SizedBox(width: 4),
                    CustomText(
                      'Year: ${populationData.year}',
                      fontSize: 12,
                      color: isDarkMode
                          ? ColorClass.textLightGray
                          : ColorClass.textSlateGray,
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.end,
          //   children: [
          //     CustomText(
          //       formatPopulation(populationData.population),
          //       fontSize: 16,
          //       fontWeight: FontWeight.bold,
          //       color: ColorClass.indigo500,
          //     ),
          //     CustomText(
          //       'Population',
          //       fontSize: 10,
          //       color: isDarkMode ? ColorClass.textLightGray : ColorClass.textSlateGray,
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  String formatPopulation(String population) {
    try {
      final number = double.parse(population.replaceAll(',', ''));
      if (number >= 1000000) return '${(number / 1000000).toStringAsFixed(1)}M';
      if (number >= 1000) return '${(number / 1000).toStringAsFixed(1)}K';
      return number.toInt().toString();
    } catch (e) {
      return population;
    }
  }
}
