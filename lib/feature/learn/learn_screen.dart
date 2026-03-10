import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kotoba_app/core/themes/app_colors.dart';
import 'package:kotoba_app/core/themes/app_text_styles.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 32),
            _buildHeader(),
            const SizedBox(height: 16),
            // const Expanded(child: _buildListLearnLevels()),
          ],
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

  Widget _buildListLearnLevels() {
    return Column(
      children: [
        Text(
          'Select Your Level',
          style: AppTextStyles.s14Medium.copyWith(color: AppColors.slate900),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
