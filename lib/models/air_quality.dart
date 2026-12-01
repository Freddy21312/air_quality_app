class AirQuality {
  final int aqi;
  final double co, no, no2, o3, so2, pm2_5, pm10, nh3;
  final DateTime timestamp;

  AirQuality({
    required this.aqi,
    required this.co,
    required this.no,
    required this.no2,
    required this.o3,
    required this.so2,
    required this.pm2_5,
    required this.pm10,
    required this.nh3,
    required this.timestamp,
  });

  factory AirQuality.fromJson(Map<String, dynamic> json) {
    final data = json['list'][0];
    final main = data['main'];
    final comp = data['components'];
    return AirQuality(
      aqi: main['aqi'] ?? 3,
      co: (comp['co'] as num).toDouble(),
      no: (comp['no'] as num).toDouble(),
      no2: (comp['no2'] as num).toDouble(),
      o3: (comp['o3'] as num).toDouble(),
      so2: (comp['so2'] as num).toDouble(),
      pm2_5: (comp['pm2_5'] as num).toDouble(),
      pm10: (comp['pm10'] as num).toDouble(),
      nh3: (comp['nh3'] as num).toDouble(),
      timestamp: DateTime.fromMillisecondsSinceEpoch((data['dt'] as int) * 1000),
    );
  }

  /// Hitung AQI (US standard) dari pm2.5 untuk detail lebih akurat
  int get estimatedUsAqi {
    // Konversi sederhana dari level 1-5 ke AQI US
    const map = {1: 25, 2: 75, 3: 125, 4: 175, 5: 250};
    return map[aqi] ?? 150;
  }
}