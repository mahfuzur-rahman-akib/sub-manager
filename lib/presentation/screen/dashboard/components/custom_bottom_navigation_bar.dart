import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/l10n/l10n.dart';
import 'package:flutter_clean_architecture/presentation/screen/dashboard/components/bottom_nav_item.dart';
import 'package:flutter_clean_architecture/presentation/theme/base/theme_extension.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({
    super.key,
    required this.onTap,
    required this.currentIndex,
  });

  final void Function(int index) onTap;
  final int currentIndex;

  @override
  State<CustomBottomNavigationBar> createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  final AutoSizeGroup group = AutoSizeGroup();

  @override
  Widget build(BuildContext context) {
    final theme = context.colors;

    return Container(
      decoration: BoxDecoration(color: theme.surface),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: BottomNavItem(
                title: context.l10n.home,
                group: group,
                onTap: () => widget.onTap(0),
                isSelected: widget.currentIndex == 0,
                image: Icons.home_filled,
              ),
            ),
            Expanded(
              child: BottomNavItem(
                title: context.l10n.subscriptions,
                group: group,
                onTap: () => widget.onTap(1),
                isSelected: widget.currentIndex == 1,
                image: Icons.subscriptions,
              ),
            ),
            Expanded(
              child: BottomNavItem(
                title: context.l10n.calendar,
                group: group,
                onTap: () => widget.onTap(2),
                isSelected: widget.currentIndex == 2,
                image: Icons.calendar_month,
              ),
            ),
            Expanded(
              child: BottomNavItem(
                title: context.l10n.analytics,
                group: group,
                onTap: () => widget.onTap(3),
                isSelected: widget.currentIndex == 3,
                image: Icons.pie_chart,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
