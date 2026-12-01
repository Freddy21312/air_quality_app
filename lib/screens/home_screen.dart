import 'package:flutter/material.dart';

import '../models/air_quality.dart';
import '../models/city_location.dart';
import '../services/air_quality_service.dart';
import '../services/location_service.dart';
import '../widgets/aqi_gauge.dart';
import '../widgets/pollutant_card.dart';
import '../utils/aqi_helper.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final AirQualityService _service;
  late final LocationService _locationService;

  AirQuality? _data;
  String _locationName = 'Lokasi Saat Ini';
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _service = AirQualityService();
    _locationService = LocationService();
    _loadCurrentLocation();
  }


  Future<void> _loadCurrentLocation() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final pos = await _locationService.getCurrentLocation();
      if (pos == null) {
        throw Exception('Izin lokasi ditolak. Cari kota secara manual.');
      }
      await _fetch(pos.latitude, pos.longitude, 'Lokasi Saat Ini');
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _fetch(double lat, double lon, String name) async {
    setState(() => _loading = true);
    try {
      final data = await _service.fetchAirQuality(lat, lon);
      setState(() {
        _data = data;
        _locationName = name;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _openSearch() async {
    final city = await Navigator.push<CityLocation>(
      context,
      MaterialPageRoute(builder: (_) => const SearchScreen()),
    );
    if (city != null) {
      await _fetch(city.lat, city.lon, '${city.name}, ${city.country}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Air Quality', style: TextStyle(fontSize: 18)),
            Text(_locationName,
                style: const TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _openSearch,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadCurrentLocation,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 60, color: Colors.red),
              const SizedBox(height: 16),
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _openSearch,
                child: const Text('Cari Kota Manual'),
              ),
            ],
          ),
        ),
      );
    }
    final data = _data!;
    return RefreshIndicator(
      onRefresh: _loadCurrentLocation,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AqiGauge(data: data),
          const SizedBox(height: 24),
          const Text('Polutan Utama',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              PollutantCard(
                name: 'PM2.5',
                value: data.pm2_5,
                icon: Icons.grain,
              ),
              PollutantCard(
                name: 'PM10',
                value: data.pm10,
                icon: Icons.blur_on,
              ),
              PollutantCard(
                name: 'O₃ (Ozon)',
                value: data.o3,
                icon: Icons.wb_sunny,
              ),
              PollutantCard(
                name: 'NO₂',
                value: data.no2,
                icon: Icons.air,
              ),
              PollutantCard(
                name: 'SO₂',
                value: data.so2,
                icon: Icons.cloud,
              ),
              PollutantCard(
                name: 'CO',
                value: data.co,
                icon: Icons.smoke_free,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.info, color: AqiHelper.color(data.aqi)),
              title: const Text('Terakhir diperbarui'),
              subtitle: Text(data.timestamp.toString().substring(0, 16)),
            ),
          ),
        ],
      ),
    );
  }
}