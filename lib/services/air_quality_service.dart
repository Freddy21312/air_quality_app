import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/air_quality.dart';
import '../models/city_location.dart';
import '../utils/constants.dart';

class AirQualityService {
  Future<AirQuality> fetchAirQuality(double lat, double lon) async {
    final uri = Uri.parse(
      '${AppConstants.baseUrl}/data/2.5/air_pollution'
      '?lat=$lat&lon=$lon&appid=${AppConstants.apiKey}',
    );
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Gagal ambil data kualitas udara (${res.statusCode})');
    }
    return AirQuality.fromJson(jsonDecode(res.body));
  }

  Future<List<CityLocation>> searchCity(String query) async {
    final uri = Uri.parse(
      '${AppConstants.baseUrl}/geo/1.0/direct'
      '?q=$query&limit=5&appid=${AppConstants.apiKey}',
    );
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Gagal cari kota (${res.statusCode})');
    }
    final List data = jsonDecode(res.body);
    return data.map((e) => CityLocation.fromJson(e)).toList();
  }
}