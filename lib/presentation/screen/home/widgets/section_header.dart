import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../theme/base/theme_extension.dart';
import '../../../theme/text/app_text.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    super.key,
    this.icon,
    this.actionLabel,
    this.onActionTap,
  });

  final String title;
  final IconData? icon;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 20, color: context.colors.primary),
          Gap(AppConstant.horizontalGap8),
        ],
        Expanded(
          child: AppText.titleLargeBold(title, color: context.colors.onSurface),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onActionTap,
            style: TextButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: AppConstant.horizontalGap8,
              ),
            ),
            child: AppText.bodyMediumBold(
              actionLabel!,
              color: context.colors.primary,
            ),
          ),
      ],
    );
  }
}
