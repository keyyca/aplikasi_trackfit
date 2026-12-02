
import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';

void main() {
  runApp(const TrackFitApp());
}

class TrackFitApp extends StatelessWidget {
  const TrackFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TrackFit',
      home: const SplashScreen(),
    );
  }
}