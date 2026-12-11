import 'package:flutter/material.dart';
import 'app_colors_widget.dart';

class PageIndicatorWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;

  const PageIndicatorWidget({
    super.key,
    required this.currentPage,
    this.totalPages = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: List.generate(
        totalPages,
        (index) {
          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 4,
            ),

            width: currentPage == index ? 12 : 10,
            height: currentPage == index ? 12 : 10,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              color: currentPage == index
                  ? AppColors.primary
                  : AppColors.inactiveDot,
            ),
          );
        },
      ),
    );
  }
}