import 'package:flutter/material.dart';
import 'package:notista/core/constants/colors.dart';


class OnboardingPageView extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const OnboardingPageView({
    Key? key,
    required this.image,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image),
          const SizedBox(height: 32),
          Text(
            title,
            style:TextStyle(fontSize: 25,color:MyColors.black,fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              subtitle,
              style: TextStyle(color: Colors.grey,),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
