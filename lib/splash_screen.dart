// import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';
import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/onboardingpage/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      const Duration(seconds: 2),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => OnboardingScreen()),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Image.asset("assests/icons/trekMate_logo.png"),
    );
  }
}
