// import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';
import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/auth/register_screen_view.dart';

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
          MaterialPageRoute(builder: (context) => RegisterScreenView()),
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
