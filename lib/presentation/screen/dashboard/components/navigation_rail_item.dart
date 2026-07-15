import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/core/constants/app_constant.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/theme_extension.dart';
import 'package:flutter_clean_architecture/presentation/theme/text/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class NavigationRailItem extends StatelessWidget {
  const NavigationRailItem({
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
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 68,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      image,
                      size: 30.w,
                      color: isSelected
                          ? context.colors.primary
                          : context.colors.disabled,
                    ),
                    Gap(AppConstant.verticalGap4),
                    AppText.bodySmall(
                      title,
                      color: isSelected
                          ? context.colors.primary
                          : context.colors.disabled,
                    ),
                    Gap(AppConstant.verticalGap4),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
