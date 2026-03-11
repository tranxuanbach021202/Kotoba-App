import 'package:flutter/material.dart';
import 'package:kotoba_app/core/themes/app_colors.dart';
import 'package:kotoba_app/core/themes/app_text_styles.dart';
import '../../data/models/course.dart';

class CourseCard extends StatelessWidget {
  final Course course;
  final VoidCallback? onTap;
  final bool? isSelected;

  const CourseCard({
    super.key,
    required this.course,
    this.onTap,
    this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isSelectCard = isSelected ?? false;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 128,
        width: 128,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelectCard ? AppColors.green : AppColors.white,
          borderRadius: BorderRadius.circular(48),
          border: Border.all(
            color: isSelectCard ? AppColors.green : AppColors.sparklingSilver,
            width: 2,
          ),
          // boxShadow: [
          //   BoxShadow(
          //     color: AppColors.slate900.withValues(alpha: 0.06),
          //     blurRadius: 8,
          //     offset: const Offset(0, 2),
          //   ),
          // ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/icon_learn_n5.png',
              width: 28,
              fit: BoxFit.cover,
              color: isSelectCard ? AppColors.white : AppColors.lazyBlue,
            ),
            const SizedBox(height: 4),
            Text(
              course.title,
              style: AppTextStyles.s16Bold.copyWith(
                color: isSelectCard ? AppColors.white : AppColors.tranquilBlack,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${course.totalLessons} bài học'.toUpperCase(),
              style: AppTextStyles.s12Medium.copyWith(
                color: isSelectCard ? AppColors.white : AppColors.slate500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
