import 'package:flutter/material.dart';
import '../models/air_quality.dart';
import '../utils/aqi_helper.dart';

class AqiGauge extends StatelessWidget {
  final AirQuality data;

  const AqiGauge({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final color = AqiHelper.color(data.aqi);
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.8), color.withOpacity(0.4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Icon(AqiHelper.icon(data.aqi), size: 80, color: Colors.white),
          const SizedBox(height: 12),
          Text(
            'AQI ${data.estimatedUsAqi}',
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            AqiHelper.label(data.aqi),
            style: const TextStyle(fontSize: 20, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            AqiHelper.advice(data.aqi),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ],
      ),
    );
  }
}