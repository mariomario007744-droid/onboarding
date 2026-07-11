import 'package:flutter/material.dart';
import 'package:test/features/onboarding/presentation/views/onboarding_first_view.dart';

void main() {
  runApp(Quran());
}

class Quran extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: OnboardingFirstView(),
    );
  }
}
