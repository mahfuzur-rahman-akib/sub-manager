import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/core/constants/app_constant.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/theme_extension.dart';
import 'package:flutter_clean_architecture/presentation/theme/text/app_text.dart';
import 'package:gap/gap.dart';

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({
    super.key,
    required this.title,
    required this.onTap,
    required this.isSelected,
    required this.image,
    required this.group,
  });

  final String title;
  final VoidCallback onTap;
  final bool isSelected;
  final IconData image;
  final AutoSizeGroup group;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.surface.withValues(alpha: 0),
      child: InkWell(
        onTap: onTap,
        highlightColor: colors.primary.withValues(alpha: 0.1),
        splashColor: colors.primary.withValues(alpha: 0.1),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(AppConstant.verticalGap8),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(
                horizontal: AppConstant.horizontalGap20,
                vertical: AppConstant.verticalGap4,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? colors.primary.withValues(alpha: 0.1)
                    : colors.surface.withValues(alpha: 0),
                borderRadius: BorderRadius.circular(AppConstant.borderRadius16),
              ),
              child: Icon(
                image,
                size: AppConstant.iconSize20,
                color: isSelected
                    ? colors.primary
                    : colors.onSurface.withValues(alpha: 0.6),
              ),
            ),
            Gap(AppConstant.verticalGap4),
            AppText.labelSmall(
              title,
              color: isSelected
                  ? colors.primary
                  : colors.onSurface.withValues(alpha: 0.6),
            ),
            Gap(AppConstant.verticalGap8),
          ],
        ),
      ),
    );
  }
}
