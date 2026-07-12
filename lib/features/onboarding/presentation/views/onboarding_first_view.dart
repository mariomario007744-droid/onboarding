import 'package:flutter/material.dart';
import 'package:test/features/onboarding/presentation/views/onboarding_second_view.dart';
import 'package:test/features/onboarding/presentation/views/widgets/image_onboarding.dart';
import 'package:test/features/onboarding/presentation/views/widgets/onboarding_view_body.dart';
import 'package:test/features/onboarding/presentation/views/widgets/skip_button_onboarding.dart';

class OnboardingFirstView extends StatelessWidget {
  const OnboardingFirstView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: ImageOnboarding(image: "assets/Picsart_26-07-12_01-47-55-584.png"),
          ),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.bottomRight,
                  child: SkipButtonOnboarding()),
                Spacer(flex: 1),
                OnboardingViewBody(
                  title: 'All Your Needs, In One Place',
                  subtitle: 'Explore thousands of products across fashion, electronics, and daily essentials with just a few taps.',
                  activeIndex: 0,
                  buttonText: 'Next',
                  onPressed: () => navigationLogic(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void navigationLogic(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context)=> OnboardingSecondView()));
  }
}





