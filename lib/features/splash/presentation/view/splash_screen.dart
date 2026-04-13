import 'package:flutter/material.dart';
import 'package:news/core/data/local_data/preferences_manager.dart';
import 'package:news/features/auth/login/login_screen.dart';
import 'package:news/features/main/main_screen.dart';
import 'package:news/features/onBordaing/view/on_boarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    _navigateAfterSplash();
    super.initState();
  }

  void _navigateAfterSplash() async {
    await Future.delayed(Duration(seconds: 3));
    final bool onBoardingComplete =
        PreferencesManager().getBool('onBoarding_complete') ?? false;
    final bool isLoggedIn =
        PreferencesManager().getBool('is_logged_in') ?? false;

    if (!mounted) return;
    if (!onBoardingComplete) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (BuildContext context) {
            return OnBoardingScreen();
          },
        ),
      );
    } else if (!isLoggedIn) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (BuildContext context) {
            return LoginScreen();
          },
        ),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (BuildContext context) {
            return MainScreen();
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset(
        'asset/images/splash.png',
        fit: BoxFit.fill,
        width: double.infinity,
      ),
    );
  }
}
