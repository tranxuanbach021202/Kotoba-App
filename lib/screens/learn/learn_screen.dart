import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:kotoba_app/core/themes/app_colors.dart';
import 'package:kotoba_app/core/themes/app_text_styles.dart';
import 'package:kotoba_app/feature/course/data/models/course.dart';
import 'package:kotoba_app/feature/course/data/repositories/course_repository.dart';
import 'package:kotoba_app/feature/course/presentation/cubit/course_cubit.dart';
import 'package:kotoba_app/feature/course/presentation/cubit/course_state.dart';

import '../../feature/course/presentation/widgets/course_card.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          CourseCubit(CourseRepository(Hive.box<Course>('courses')))
            ..loadCourses(),
      child: Scaffold(
        backgroundColor: AppColors.bgColor,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              _buildHeader(),
              const SizedBox(height: 24),
              _buildLevelLabel(),
              const SizedBox(height: 12),
              // Expanded(child: SizedBox()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'learn_title'.tr(),
                style: AppTextStyles.s30Bold.copyWith(
                  color: AppColors.slate900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'learn_subtitle'.tr(),
                maxLines: 2,
                style: AppTextStyles.s16Medium.copyWith(
                  color: AppColors.slate500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: AppColors.green.withValues(alpha: 0.1),
          ),
          child: Icon(
            Icons.account_circle_outlined,
            size: 24,
            color: AppColors.green,
          ),
        ),
      ],
    );
  }

  Widget _buildLevelLabel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'learn_title_level'.tr().toUpperCase(),
          style: AppTextStyles.s18Bold.copyWith(color: AppColors.slate900),
        ),
        const SizedBox(height: 16),
        BlocBuilder<CourseCubit, CourseState>(
          builder: (context, state) {
            if (state is CourseLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is CourseError) {
              return Center(
                child: Text(
                  state.message,
                  style: AppTextStyles.s14Medium.copyWith(
                    color: AppColors.slate500,
                  ),
                ),
              );
            }
            if (state is CourseLoaded) {
              if (state.courses.isEmpty) {
                return Center(
                  child: Text(
                    'Không có khóa học nào',
                    style: AppTextStyles.s14Medium.copyWith(
                      color: AppColors.slate500,
                    ),
                  ),
                );
              }

              return SizedBox(
                height: 128,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.courses.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    return CourseCard(
                      course: state.courses[index],
                      isSelected: index == 0,
                    );
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
