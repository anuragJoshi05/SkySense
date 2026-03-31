import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:sky_sense/worker/worker.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  late String temp1;
  late String humidity1;
  String location1 = 'Stockholm';
  late String airSpeed1;
  late String description1;
  late String state1;
  late String icon1;
  bool _isLoadingStarted = false;

  Future<void> startApp(String city) async {
    final worker instance = worker(location: city);
    await instance.getData();
    temp1 = instance.temp;
    humidity1 = instance.humidity;
    location1 = instance.location;
    airSpeed1 = instance.airSpeed;
    description1 = instance.description;
    state1 = instance.state;
    icon1 = instance.icon;

    if (!mounted) return;

    await Future<void>.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      '/home',
      arguments: {
        'tempValue': temp1,
        'humidityValue': humidity1,
        'locationValue': location1,
        'airSpeedValue': airSpeed1,
        'descriptionValue': description1,
        'stateValue': state1,
        'iconValue': icon1,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? search =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final candidateLocation = search?['searchText']?.toString().trim();
    if (candidateLocation != null && candidateLocation.isNotEmpty) {
      location1 = candidateLocation;
    }

    if (!_isLoadingStarted) {
      _isLoadingStarted = true;
      startApp(location1);
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF070B1B), Color(0xFF1A1F43), Color(0xFF3B2B75)],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00D2FF).withOpacity(0.25),
                      blurRadius: 28,
                    ),
                  ],
                ),
                child: Image.asset('lib/images/skySenseLogo.png', height: 150),
              ),
              const SizedBox(height: 24),
              const Text(
                'SKY SENSE',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 8,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Forecasting your next move',
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
              const SizedBox(height: 28),
              const SpinKitThreeBounce(
                color: Color(0xFF00D2FF),
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
