import 'package:flutter/material.dart';
import 'package:weather_app/weather_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
	final WeatherPage _page = WeatherPage();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: _page
    );
  }
}