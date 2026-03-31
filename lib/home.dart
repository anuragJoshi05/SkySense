import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:weather_icons/weather_icons.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController searchController = TextEditingController();

  final List<String> cityName = const [
    'Bali',
    'Paris',
    'Copenhagen',
    'Stockholm',
    'Oslo',
    'Rome',
    'Barcelona',
    'Amsterdam',
    'Berlin',
    'Venice',
    'Prague',
    'Vienna',
    'Madrid',
    'Edinburgh',
    'Liverpool',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _performSearch(String value) {
    final searchText = value.trim();
    if (searchText.isEmpty) {
      return;
    }

    Navigator.pushReplacementNamed(
      context,
      '/loading',
      arguments: {'searchText': searchText},
    );
  }

  String _capitalize(String s) {
    if (s.isEmpty) return s;
    return s.substring(0, 1).toUpperCase() + s.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? info =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (info == null) {
      return const Scaffold(
        body: Center(
          child: SpinKitWave(color: Color(0xFF00D2FF), size: 48),
        ),
      );
    }

    final String finalDescription = info['descriptionValue'] ?? 'N/A';
    final String finalLocation = info['locationValue'] ?? 'N/A';
    final String finalTemp = info['tempValue'] ?? 'N/A';
    final String finalAirSpeed = info['airSpeedValue'] ?? 'N/A';
    final String finalHumidity = info['humidityValue'] ?? 'N/A';
    final String finalIcon = info['iconValue'] ?? '01d';

    final random = Random();
    final String city = cityName[random.nextInt(cityName.length)];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A1026),
              Color(0xFF1B1E3D),
              Color(0xFF342767),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 22),
            child: Column(
              children: [
                _GlassCard(
                  child: Row(
                    children: [
                      const Icon(Icons.travel_explore_rounded,
                          color: Color(0xFF00D2FF)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: searchController,
                          style: const TextStyle(color: Colors.white),
                          onSubmitted: _performSearch,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search $city',
                            hintStyle:
                                TextStyle(color: Colors.white.withOpacity(0.55)),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => _performSearch(searchController.text),
                        icon: const Icon(Icons.arrow_forward_rounded,
                            color: Color(0xFF9C88FF)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _capitalize(finalDescription),
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.75),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              finalLocation.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Image.network(
                        'https://openweathermap.org/img/wn/$finalIcon@2x.png',
                        width: 90,
                        height: 90,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _GlassCard(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          BoxedIcon(WeatherIcons.thermometer,
                              color: Color(0xFF00D2FF), size: 26),
                          SizedBox(width: 8),
                          Text(
                            'Temperature',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [Color(0xFF00D2FF), Color(0xFF9C88FF)],
                            ).createShader(bounds),
                            child: Text(
                              finalTemp,
                              style: const TextStyle(
                                fontSize: 92,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                height: 1,
                              ),
                            ),
                          ),
                          const Text(
                            '°C',
                            style: TextStyle(
                              fontSize: 44,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFE2E5FF),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        icon: WeatherIcons.strong_wind,
                        label: 'Wind',
                        value: finalAirSpeed,
                        unit: 'km/h',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MetricCard(
                        icon: WeatherIcons.humidity,
                        label: 'Humidity',
                        value: finalHumidity,
                        unit: '%',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'SKY SENSE',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.72),
                    letterSpacing: 7,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
  });

  final IconData icon;
  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BoxedIcon(icon, color: const Color(0xFF00D2FF), size: 24),
          const SizedBox(height: 12),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
          ),
          Text(
            unit,
            style: TextStyle(color: Colors.white.withOpacity(0.68)),
          ),
        ],
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child, this.padding = const EdgeInsets.all(14)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white.withOpacity(0.08),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}
