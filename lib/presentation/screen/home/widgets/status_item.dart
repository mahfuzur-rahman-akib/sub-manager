import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/core/constants/app_constant.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/theme_extension.dart';
import 'package:flutter_clean_architecture/presentation/theme/text/app_text.dart';
import 'package:gap/gap.dart';

class StatusItem extends StatelessWidget {
  const StatusItem({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppConstant.borderRadius20),
        border: Border.all(color: colors.border.withValues(alpha: .6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: AppConstant.borderRadius40,
            height: AppConstant.borderRadius40,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: AppConstant.iconSize20,
              color: colors.primary,
            ),
          ),

          Gap(AppConstant.verticalGap8),

          AppText.headlineSmallBold(
            value,
            color: colors.onSurface,
            textAlign: TextAlign.center,
          ),

          Gap(AppConstant.verticalGap4),

          AppText.labelMedium(
            label,
            color: colors.onSurface.withValues(alpha: 0.65),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
