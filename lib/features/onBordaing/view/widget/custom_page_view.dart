import 'package:flutter/material.dart';
import 'package:news/features/onBordaing/model/page_view_model.dart';

class CustomPageView extends StatelessWidget {
  const CustomPageView({super.key, required this.modelCard});
  final PageViewModel modelCard;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Image.asset(modelCard.image),
          SizedBox(height: 24),
          Text(
            modelCard.title,
            style: TextStyle(
              color: Color(0xff4E4B66),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 24),
          Text(
            textAlign: TextAlign.center,
            modelCard.desc,
            style: TextStyle(
              color: Color(0xff6E7191),
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
