import 'package:flutter/material.dart';
import 'app_colors_widget.dart';

class OnboardingContentWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const OnboardingContentWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          imagePath,
          width: 280,
          height: 260,
          fit: BoxFit.contain,
        ),

        const SizedBox(height: 30),

        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: AppColors.heading,
            height: 1.3,
          ),
        ),

        const SizedBox(height: 16),

        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            color: AppColors.subtitle,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}