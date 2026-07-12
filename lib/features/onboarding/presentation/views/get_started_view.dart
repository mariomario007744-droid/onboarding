import 'package:flutter/material.dart';
import 'package:test/core/widgets/custom_button.dart';
import 'package:test/features/onboarding/presentation/views/widgets/subtitle_view.dart';
import 'package:test/features/onboarding/presentation/views/widgets/title_view.dart';

class GetStartedView extends StatelessWidget {
  static const String routeName = '/get_started_view';
  const GetStartedView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset('assets/Picsart_26-07-11_23-22-36-731.png'),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,

                children: [
                  Container(
                    color: ThemeData().scaffoldBackgroundColor,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: TitleView(text: 'Titele'),
                        ),
                        SizedBox(height: 8),
                        SubtitleView(
                          text:
                              'Subtitle',
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.02,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: CustomButton(
                                text: "Let's get started",
                                onPressed: () =>
                                    navigateToCreateAccount(context),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 10,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  navigateToCreateAccount(BuildContext context) {}

  navigateToLogIn(BuildContext context) {}
}
