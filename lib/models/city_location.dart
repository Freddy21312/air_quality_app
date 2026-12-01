class CityLocation {
  final String name;
  final String country;
  final double lat;
  final double lon;

  CityLocation({
    required this.name,
    required this.country,
    required this.lat,
    required this.lon,
  });

  factory CityLocation.fromJson(Map<String, dynamic> json) {
    return CityLocation(
      name: json['name'] ?? '',
      country: json['country'] ?? '',
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
    );
  }
}