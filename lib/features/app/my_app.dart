import 'package:flutter/material.dart';
import 'package:news/core/theme/light_theme.dart';
import 'package:news/features/splash/presentation/view/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News',
      theme: lightTheme,
      home: SplashScreen(),
    );
  }
}
