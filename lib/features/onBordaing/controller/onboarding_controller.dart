import 'package:flutter/material.dart';
import 'package:news/core/mixin/safenotifay.dart';

class OnboardingController extends ChangeNotifier with Safenotifay {
  final PageController pageController = PageController();
  int currentIndex = 0;
  bool lastPage = false;
  void pageChangeIndex(int index) {

    if (index == 2) {
      lastPage = true;
    } else {
      lastPage = false;
    }
    currentIndex = index;
    notify();
  }

  void nextPageController() {
    pageController.nextPage(
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    notify();
  }
}
