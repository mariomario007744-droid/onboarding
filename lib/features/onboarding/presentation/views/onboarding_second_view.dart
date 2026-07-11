import 'package:flutter/material.dart';
import 'package:test/features/onboarding/presentation/views/widgets/image_onboarding.dart';
import 'package:test/features/onboarding/presentation/views/widgets/onboarding_view_body.dart';
import 'package:test/features/onboarding/presentation/views/widgets/skip_button_onboarding.dart';

class OnboardingSecondView extends StatelessWidget {
  const OnboardingSecondView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: ImageOnboarding(image: 'assets/Picsart_26-07-11_22-06-55-394.png'),
          ),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.bottomRight,
                  child: SkipButtonOnboarding()),
                Spacer(flex: 1),
                OnboardingViewBody(
                  activeIndex: 1,
                  title: 'Detailed Info, Smarter Decisions',
                  subtitle:
                      'Get all the details you need from sizes to descriptions, making your shopping experience smooth and hassle-free.',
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





