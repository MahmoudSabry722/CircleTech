import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import '../../../onboarding/presentation/screens/onboarding_screen.dart';
import '../widget/had_pen_background.dart';
import '../widget/welcome_header_section.dart';
import '../widget/smart_pen_illustration.dart';
import '../widget/welcome_bottom_action_section.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060D1A),
      body: Stack(
        alignment: Alignment.center,
        children: [
          const HadPenBackground(),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.w(24),
                vertical: context.h(18),
              ),
              child: Column(
                children: [
                  SizedBox(height: context.h(12)),
                  const WelcomeHeaderSection(),
                  Expanded(
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: const SmartPenIllustration(),
                      ),
                    ),
                  ),
                  SizedBox(height: context.h(12)),
                  WelcomeBottomActionSection(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OnboardingScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}