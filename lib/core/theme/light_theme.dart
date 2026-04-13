import 'package:flutter/material.dart';
import 'package:news/core/theme/ligth_color.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    secondary: Color(0xff3A4640),
    primaryContainer: Color(0xffFFFFFF),
  ),
  appBarTheme: AppBarTheme(
    titleTextStyle: TextStyle(
      color: Colors.black,
      fontSize: 16,
      fontWeight: FontWeight.w700,
    ),
  ),
  scaffoldBackgroundColor: Color(0xffF5F5F5),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: Color(0xffC53030)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      foregroundColor: Color(0xffFFFCFC),
      backgroundColor: LightColor.primaryColor,
    ),
  ),
  textTheme: TextTheme(
    displaySmall: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 28,
      fontWeight: FontWeight.w400,
    ),
    labelSmall: TextStyle(color: Color(0xff9E9E9E), fontSize: 14),
    labelMedium: TextStyle(
      color: Color(0xff3A4640),
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    titleSmall: TextStyle(
      color: Color(0xff3A4640),
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    titleMedium: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    titleLarge: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 20,
      fontWeight: FontWeight.w400,
    ),
    displayLarge: TextStyle(
      color: Color(0xff161F1B),
      fontSize: 32,
      fontWeight: FontWeight.w400,
    ),

    //isDone Tasks
    displayMedium: TextStyle(
      color: Color(0xff6A6A6A),
      fontSize: 16,
      fontWeight: FontWeight.w400,
      decoration: TextDecoration.lineThrough,
      decorationColor: Color(0xff6A6A6A),
    ),
  ),
  splashFactory: NoSplash.splashFactory,

  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: LightColor.backgroundColorColor,
    selectedItemColor: LightColor.primaryColor,
    unselectedItemColor: Color(0xff363636),
    type: BottomNavigationBarType.fixed,
    showSelectedLabels: true,
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(color: Colors.black),
);
