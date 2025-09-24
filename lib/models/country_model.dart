class Country {
  final String country;
  final List<CityPopulation> populationCounts;

  Country({required this.country, required this.populationCounts});

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      country: json['country']?.toString() ?? 'Unknown', // fallback
      populationCounts:
          (json['populationCounts'] as List?)
              ?.map((city) => CityPopulation.fromJson(city))
              .toList() ??
          [], // fallback empty list
    );
  }
}

class CityPopulation {
  final String city;
  final String population;
  final String year;

  CityPopulation({
    required this.city,
    required this.population,
    required this.year,
  });

  factory CityPopulation.fromJson(Map<String, dynamic> json) {
    return CityPopulation(
      city: json['city']?.toString() ?? 'Unknown',
      population: json['population']?.toString() ?? '0',
      year: json['year']?.toString() ?? 'Unknown',
    );
  }
}
