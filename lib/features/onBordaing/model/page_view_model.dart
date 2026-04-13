import 'package:news/core/constants/assets.dart';

class PageViewModel {
  final String title;
  final String image;
  final String desc;

  PageViewModel({required this.image, required this.title, required this.desc});
}

final List pageViewList = [
  PageViewModel(
    image: Assets.imagesOnBordaing1,
    title: 'Trending News',
    desc:
        'Stay in the loop with the biggest breaking stories in a stunning visual slider. Just swipe to explore what’s trending right now!',
  ),
  PageViewModel(
    image: Assets.imagesOnBordaing2,
    title: 'Pick What You Love',
    desc:
        'No more endless scrolling! Tap into your favorite topics like Tech, Politics, or Sports and get personalized news in seconds',
  ),
  PageViewModel(
    image: Assets.imagesOnBordaing3,
    title: 'Save It. Read It Later. Stay Smart.',
    desc:
        'Found something interesting? Tap the bookmark and come back to it anytime. Never lose a great read again!',
  ),
];
