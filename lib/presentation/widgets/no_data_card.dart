import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/theme_extension.dart';
import 'package:flutter_clean_architecture/presentation/theme/text/app_text.dart';
import 'package:gap/gap.dart';
import '../../../core/constants/app_constant.dart';

class NoDataCard extends StatelessWidget {
  const NoDataCard({
    required this.title,
    this.message,
    this.icon,
    super.key,
  });

  final String title;
  final String? message;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppConstant.horizontalGap24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon ?? Icons.hourglass_empty_rounded,
              size: 64,
              color: context.colors.border,
            ),
            Gap(AppConstant.verticalGap16),
            AppText.bodyLargeBold(
              title,
              color: context.colors.onSurface,
              textAlign: TextAlign.center,
            ),
            if (message != null) ...[
              Gap(AppConstant.verticalGap8),
              AppText.bodyMedium(
                message!,
                color: context.colors.onSurface,
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
