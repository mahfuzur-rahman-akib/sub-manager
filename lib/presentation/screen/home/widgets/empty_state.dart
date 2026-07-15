import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/presentation/widgets/app_empty_state.dart';
import '../../../../l10n/l10n.dart';
import '../../../theme/base/theme_extension.dart';
import '../../../theme/text/app_text.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({required this.onAddSubscription, super.key});

  final VoidCallback onAddSubscription;

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      title: context.l10n.noSubscriptionsYet,
      description: context.l10n.addFirstSubscription,
      icon: Icons.subscriptions_outlined,
      action: FilledButton.icon(
        onPressed: onAddSubscription,
        icon: const Icon(Icons.add_rounded),
        label: AppText.bodyMediumBold(
          context.l10n.addSubscription,
          color: context.colors.background,
        ),
      ),
    );
  }
}
