import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_constant.dart';
import '../../../domain/enum/currency.dart';
import '../../../l10n/l10n.dart';
import '../../theme/base/theme_extension.dart';
import '../../theme/cubit/app_theme_cubit.dart';
import '../../theme/cubit/app_theme_state.dart';
import '../../theme/text/app_text.dart';
import 'cubits/settings_cubit.dart';

class SettingsPortraitView extends StatelessWidget {
  const SettingsPortraitView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: AppBar(
        title: AppText.titleLargeBold(
          context.l10n.settings,
          color: context.colors.onSurface,
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settingsState) {
          return BlocBuilder<AppThemeCubit, AppThemeState>(
            builder: (context, themeState) {
              if (settingsState.status.isLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    color: context.colors.primary,
                  ),
                );
              }

              final settings = settingsState.settings;

              return ListView(
                padding: EdgeInsets.all(AppConstant.horizontalGap16),
                children: [
                  _SettingsSection(
                    title: context.l10n.preferences,
                    children: [
                      _SettingsTile(
                        title: context.l10n.themeMode,
                        subtitle: themeState.currentTheme.displayName,
                        icon: Icons.palette_outlined,
                        onTap: () => _showThemeDialog(context),
                      ),
                      _SettingsTile(
                        title: context.l10n.defaultCurrency,
                        subtitle:
                            "${Currency.fromCode(settings?.defaultCurrency ?? "USD").label} (${settings?.defaultCurrency ?? "USD"})",
                        icon: Icons.payments_outlined,
                        onTap: () => _showCurrencyDialog(context),
                      ),
                      _SettingsSwitchTile(
                        title: context.l10n.notifications,
                        icon: Icons.notifications_none_rounded,
                        value: settings?.notificationsEnabled ?? true,
                        onChanged: (v) {
                          context.read<SettingsCubit>().updateNotifications(v);
                        },
                      ),
                    ],
                  ),
                  Gap(AppConstant.verticalGap24),
                  _SettingsSection(
                    title: "App Info",
                    children: [
                      _SettingsTile(
                        title: context.l10n.privacyPolicy,
                        subtitle: context.l10n.privacyPolicyDesc,
                        icon: Icons.privacy_tip_outlined,
                        onTap: () {},
                      ),
                      _SettingsTile(
                        title: context.l10n.version,
                        subtitle: "1.0.0",
                        icon: Icons.info_outline_rounded,
                        isLast: true,
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return BlocBuilder<AppThemeCubit, AppThemeState>(
          builder: (context, state) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstant.borderRadius20),
              ),
              title: AppText.titleLargeBold(context.l10n.selectTheme),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: state.themes.map((theme) {
                  return RadioListTile<String>(
                    title: AppText.bodyMedium(theme.displayName),
                    value: theme.displayName,
                    groupValue: state.currentTheme.displayName,
                    activeColor: context.colors.primary,
                    onChanged: (value) {
                      if (value != null) {
                        context.read<AppThemeCubit>().setThemeByName(value);
                        Navigator.pop(dialogContext);
                      }
                    },
                  );
                }).toList(),
              ),
            );
          },
        );
      },
    );
  }

  void _showCurrencyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstant.borderRadius20),
              ),
              title: AppText.titleLargeBold(context.l10n.defaultCurrency),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: Currency.values.length,
                  itemBuilder: (context, index) {
                    final currency = Currency.values[index];
                    return RadioListTile<String>(
                      title: AppText.bodyMedium(
                        "${currency.label} (${currency.code})",
                      ),
                      value: currency.code,
                      groupValue: state.settings?.defaultCurrency ?? "USD",
                      activeColor: context.colors.primary,
                      onChanged: (value) {
                        if (value != null) {
                          context.read<SettingsCubit>().updateCurrency(value);
                          Navigator.pop(dialogContext);
                        }
                      },
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: AppConstant.horizontalGap4,
            bottom: AppConstant.verticalGap8,
          ),
          child: AppText.labelMediumBold(
            title.toUpperCase(),
            color: context.colors.onSurface.withValues(alpha: 0.5),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(AppConstant.borderRadius20),
            border: Border.all(
              color: context.colors.border.withValues(alpha: 0.5),
            ),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.isLast = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstant.borderRadius20),
          ),
          leading: Container(
            padding: EdgeInsets.all(AppConstant.horizontalGap8),
            decoration: BoxDecoration(
              color: context.colors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppConstant.borderRadius8),
            ),
            child: Icon(
              icon,
              size: AppConstant.iconSize20,
              color: context.colors.primary,
            ),
          ),
          title: AppText.bodyLargeBold(title, color: context.colors.onSurface),
          subtitle: AppText.bodySmall(
            subtitle,
            color: context.colors.onSurface.withValues(alpha: 0.6),
          ),
          trailing: Icon(
            Icons.chevron_right_rounded,
            color: context.colors.onSurface.withValues(alpha: 0.3),
          ),
        ),
        if (!isLast)
          Divider(
            height: 1,
            indent: 56,
            endIndent: 16,
            color: context.colors.border.withValues(alpha: 0.5),
          ),
      ],
    );
  }
}

class _SettingsSwitchTile extends StatelessWidget {
  const _SettingsSwitchTile({
    required this.title,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(AppConstant.horizontalGap8),
        decoration: BoxDecoration(
          color: context.colors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(AppConstant.borderRadius8),
        ),
        child: Icon(
          icon,
          size: AppConstant.iconSize20,
          color: context.colors.primary,
        ),
      ),
      title: AppText.bodyLargeBold(title, color: context.colors.onSurface),
      trailing: Switch.adaptive(
        value: value,
        onChanged: onChanged,
        activeColor: context.colors.primary,
      ),
    );
  }
}
