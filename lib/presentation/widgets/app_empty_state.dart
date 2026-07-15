import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../core/constants/app_constant.dart';
import '../theme/base/theme_extension.dart';
import '../theme/text/app_text.dart';

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    required this.title,
    required this.description,
    required this.icon,
    this.action,
    super.key,
  });

  final String title;
  final String description;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppConstant.horizontalGap24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: context.colors.primary.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 48,
                color: context.colors.primary,
              ),
            ),
            Gap(AppConstant.verticalGap20),
            AppText.titleLargeBold(
              title,
              color: context.colors.onSurface,
              textAlign: TextAlign.center,
            ),
            Gap(AppConstant.verticalGap8),
            AppText.bodyMedium(
              description,
              color: context.colors.onSurface.withValues(alpha: 0.6),
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[
              Gap(AppConstant.verticalGap24),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
